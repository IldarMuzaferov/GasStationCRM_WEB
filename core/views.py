
from datetime import date, datetime, timedelta
from decimal import Decimal

from django.contrib import messages
from django.contrib.auth.decorators import login_required
from django.core.exceptions import PermissionDenied
from django.db import transaction
from django.db.models import (
    Count, F, Q, Sum, Value, IntegerField,
)
from django.db.models.functions import Coalesce, TruncDate
from django.shortcuts import get_object_or_404, redirect, render

from core.forms import (
    OrderCreateForm, OrderItemFormSet, OrderStatusForm,
    RequestAssignFinishForm, RequestCreateForm, ShiftPaymentForm,
    WashProgramForm, WashShiftOpenForm, WriteOffForm,
)
from core.models import (
    Azs, Client, Consumable, Employee, EmployeeRole, Order,
    OrderStatus, Request, RequestStatus, ShiftPayment, StatusHistory,
    Supply, UserProfile, WashShift, WashShiftStatus, WriteOff,
)
from core.permissions import (
    ROLE_ENGINEERS, ROLE_OWNER, ROLE_STORE, ROLE_WASH,
    get_user_role, is_manager, role_required,
)



def _get_employee(user):
    """Сотрудник, к которому привязан пользователь (None у суперюзера без profile)."""
    if not user.is_authenticated:
        return None
    profile = (
        UserProfile.objects.filter(user=user)
        .select_related('employee', 'employee__azs')
        .first()
    )
    return profile.employee if profile else None


def _now() -> datetime:
    """Naive datetime для согласия с timestamp without time zone."""
    return datetime.now()




@login_required
def dashboard(request):
    role = get_user_role(request.user)
    today = date.today()
    week_ago = today - timedelta(days=7)

    metrics = {
        'azs_total': Azs.objects.count(),
        'employees_total': Employee.objects.count(),
        'clients_total': Client.objects.count(),

        'requests_open': Request.objects.exclude(
            status__in=[RequestStatus.DONE, RequestStatus.CANCELLED, RequestStatus.REJECTED]
        ).count(),
        'requests_critical': Request.objects.filter(
            status__in=[RequestStatus.NEW, RequestStatus.IN_PROGRESS],
            priority='критический',
        ).count(),
        'requests_today': Request.objects.filter(created_at__date=today).count(),

        'orders_open': Order.objects.exclude(
            status__in=[OrderStatus.DONE, OrderStatus.CANCELLED]
        ).count(),
        'orders_today': Order.objects.filter(created_at__date=today).count(),
        'orders_revenue_week': Order.objects.filter(
            status=OrderStatus.DONE, finished_at__date__gte=week_ago,
        ).aggregate(total=Coalesce(Sum('total_amount'), Value(Decimal('0'))))['total'],

        'wash_open_shifts': WashShift.objects.filter(status=WashShiftStatus.OPEN).count(),
        'wash_revenue_week': ShiftPayment.objects.filter(
            paid_at__date__gte=week_ago,
        ).aggregate(total=Coalesce(Sum('amount'), Value(Decimal('0'))))['total'],

        'low_stock_count': Consumable.objects.filter(
            qty_current__lte=F('qty_min')
        ).count(),
    }

    low_stock = (
        Consumable.objects.filter(qty_current__lte=F('qty_min'))
        .order_by('qty_current')[:8]
    )
    recent_requests = (
        Request.objects.select_related('requester', 'requester__azs', 'assignee')
        .order_by('-created_at')[:8]
    )
    recent_orders = (
        Order.objects.select_related('client', 'tire_service')
        .order_by('-created_at')[:8]
    )

    return render(request, 'core/dashboard.html', {
        'metrics': metrics,
        'low_stock': low_stock,
        'recent_requests': recent_requests,
        'recent_orders': recent_orders,
        'is_manager': role == EmployeeRole.MANAGER.value or request.user.is_superuser,
    })



@login_required
def requests_list(request):
    qs = Request.objects.select_related(
        'requester', 'requester__azs', 'assignee'
    ).order_by('-created_at')

    status = request.GET.get('status', '')
    priority = request.GET.get('priority', '')
    azs_id = request.GET.get('azs', '')

    if status:
        qs = qs.filter(status=status)
    if priority:
        qs = qs.filter(priority=priority)
    if azs_id:
        qs = qs.filter(requester__azs_id=azs_id)

    return render(request, 'core/requests/list.html', {
        'requests': qs[:200],
        'statuses': RequestStatus.choices,
        'priorities': [
            ('низкий', 'Низкий'), ('средний', 'Средний'),
            ('высокий', 'Высокий'), ('критический', 'Критический'),
        ],
        'azs_list': Azs.objects.all(),
        'filters': {'status': status, 'priority': priority, 'azs': azs_id},
    })


@login_required
def request_detail(request, pk):
    obj = get_object_or_404(
        Request.objects.select_related('requester', 'requester__azs', 'assignee'),
        pk=pk,
    )
    history = obj.status_history.order_by('-changed_at')
    write_offs = obj.write_offs.select_related('consumable').order_by('-occurred_at')
    employee = _get_employee(request.user)
    role = get_user_role(request.user)
    can_take = (
        obj.assignee_id is None
        and obj.status == RequestStatus.NEW
        and (
            is_manager(request.user)
            or role in {r.value for r in ROLE_ENGINEERS}
        )
    )
    can_finish = (
        obj.status == RequestStatus.IN_PROGRESS
        and (
            is_manager(request.user)
            or (employee and obj.assignee_id == employee.id)
        )
    )
    can_writeoff = (
        obj.status in {RequestStatus.NEW, RequestStatus.IN_PROGRESS}
        and (
            is_manager(request.user)
            or role in {r.value for r in (ROLE_ENGINEERS | ROLE_STORE)}
        )
    )
    return render(request, 'core/requests/detail.html', {
        'req': obj,
        'history': history,
        'write_offs': write_offs,
        'can_take': can_take,
        'can_finish': can_finish,
        'can_writeoff': can_writeoff,
    })


@role_required(*ROLE_OWNER)
def request_create(request):
    employee = _get_employee(request.user)

    if request.method == 'POST':
        form = RequestCreateForm(request.POST)
        if form.is_valid():
            req_employee = employee or (
                Employee.objects.filter(role=EmployeeRole.OWNER).first()
                or Employee.objects.first()
            )
            with transaction.atomic():
                req = form.save(commit=False)
                req.requester = req_employee
                req.status = RequestStatus.NEW
                req.created_at = _now()
                req.save()
                StatusHistory.objects.create(
                    request=req,
                    status_before=None,
                    status_after=RequestStatus.NEW,
                    changed_at=_now(),
                )
            messages.success(request, f'Заявка #{req.id} создана.')
            return redirect('request_detail', pk=req.id)
    else:
        form = RequestCreateForm()

    return render(request, 'core/requests/form.html', {'form': form})


@role_required(*ROLE_ENGINEERS)
def request_take(request, pk):
    obj = get_object_or_404(Request, pk=pk)
    employee = _get_employee(request.user)

    if obj.status != RequestStatus.NEW or obj.assignee_id is not None:
        messages.error(request, 'Заявку нельзя взять в работу.')
        return redirect('request_detail', pk=pk)

    assignee = employee or Employee.objects.filter(
        role__in=[EmployeeRole.STATION_WORKER, EmployeeRole.TIRE_MASTER]
    ).first() or Employee.objects.first()

    with transaction.atomic():
        prev = obj.status
        obj.assignee = assignee
        obj.status = RequestStatus.IN_PROGRESS
        obj.started_at = _now()
        obj.save(update_fields=['assignee', 'status', 'started_at'])
        StatusHistory.objects.create(
            request=obj, status_before=prev,
            status_after=RequestStatus.IN_PROGRESS, changed_at=_now(),
        )
    messages.success(request, 'Заявка взята в работу.')
    return redirect('request_detail', pk=pk)


@role_required(*ROLE_ENGINEERS)
def request_finish(request, pk):
    obj = get_object_or_404(Request, pk=pk)
    employee = _get_employee(request.user)
    if not is_manager(request.user) and (employee is None or obj.assignee_id != employee.id):
        raise PermissionDenied('Нельзя завершить чужую заявку.')

    if obj.status != RequestStatus.IN_PROGRESS:
        messages.error(request, 'Завершить можно только заявку «в работе».')
        return redirect('request_detail', pk=pk)

    if request.method == 'POST':
        form = RequestAssignFinishForm(request.POST)
        if form.is_valid():
            with transaction.atomic():
                prev = obj.status
                obj.status = RequestStatus.DONE
                obj.finished_at = _now()
                comment = form.cleaned_data['comment']
                if comment:
                    obj.assignee_comment = comment
                obj.save(update_fields=['status', 'finished_at', 'assignee_comment'])
                StatusHistory.objects.create(
                    request=obj, status_before=prev,
                    status_after=RequestStatus.DONE, changed_at=_now(),
                )
            messages.success(request, 'Заявка закрыта.')
            return redirect('request_detail', pk=pk)
    else:
        form = RequestAssignFinishForm(initial={'comment': obj.assignee_comment or ''})
    return render(request, 'core/requests/finish.html', {'form': form, 'req': obj})


@role_required(*ROLE_ENGINEERS, *ROLE_STORE)
def request_writeoff(request, pk):
    obj = get_object_or_404(Request, pk=pk)

    if obj.status not in {RequestStatus.NEW, RequestStatus.IN_PROGRESS}:
        messages.error(request, 'Списание возможно только по активной заявке.')
        return redirect('request_detail', pk=pk)

    if request.method == 'POST':
        form = WriteOffForm(request.POST)
        if form.is_valid():
            consumable: Consumable = form.cleaned_data['consumable']
            qty: int = form.cleaned_data['quantity']
            with transaction.atomic():
                locked = Consumable.objects.select_for_update().get(pk=consumable.pk)
                if qty > locked.qty_current:
                    form.add_error(
                        'quantity',
                        f'На складе только {locked.qty_current} {locked.unit}.',
                    )
                else:
                    WriteOff.objects.create(
                        consumable=locked, request=obj,
                        quantity=qty, occurred_at=_now(),
                    )
                    locked.qty_current -= qty
                    locked.save(update_fields=['qty_current'])
                    messages.success(
                        request,
                        f'Списано {qty} {locked.unit} «{locked.title}».',
                    )
                    return redirect('request_detail', pk=pk)
    else:
        form = WriteOffForm()
    return render(request, 'core/requests/writeoff.html', {'form': form, 'req': obj})




@login_required
def orders_list(request):
    qs = Order.objects.select_related(
        'client', 'tire_service', 'tire_service__azs', 'assignee'
    ).order_by('-created_at')

    status = request.GET.get('status', '')
    azs_id = request.GET.get('azs', '')
    search = request.GET.get('q', '').strip()

    if status:
        qs = qs.filter(status=status)
    if azs_id:
        qs = qs.filter(tire_service__azs_id=azs_id)
    if search:
        qs = qs.filter(
            Q(client__name__icontains=search)
            | Q(client__phone__icontains=search)
            | Q(client__car_number__icontains=search)
        )

    return render(request, 'core/orders/list.html', {
        'orders': qs[:200],
        'statuses': OrderStatus.choices,
        'azs_list': Azs.objects.all(),
        'filters': {'status': status, 'azs': azs_id, 'q': search},
    })


@login_required
def order_detail(request, pk):
    obj = get_object_or_404(
        Order.objects.select_related(
            'client', 'tire_service', 'tire_service__azs', 'assignee',
        ),
        pk=pk,
    )
    items = obj.items.select_related('work_type').all()
    storage = obj.tire_storage.all()
    role = get_user_role(request.user)
    can_change_status = (
        obj.status not in {OrderStatus.DONE, OrderStatus.CANCELLED}
        and (
            is_manager(request.user)
            or role in {r.value for r in ROLE_ENGINEERS}
        )
    )
    status_form = OrderStatusForm(initial={'status': obj.status})
    return render(request, 'core/orders/detail.html', {
        'order': obj, 'items': items, 'storage': storage,
        'can_change_status': can_change_status,
        'status_form': status_form,
    })


@role_required(*ROLE_ENGINEERS)
def order_create(request):
    if request.method == 'POST':
        form = OrderCreateForm(request.POST)
        formset = OrderItemFormSet(request.POST, instance=Order())
        if form.is_valid() and formset.is_valid():
            with transaction.atomic():
                order: Order = form.save(commit=False)
                order.status = OrderStatus.NEW
                order.created_at = _now()
                order.total_amount = Decimal('0')
                order.save()

                total = Decimal('0')
                formset.instance = order
                items = formset.save(commit=False)
                for it in items:
                    it.line_total = (
                        Decimal(it.quantity) * it.unit_price
                    ).quantize(Decimal('0.01'))
                    total += it.line_total
                    it.save()
                for obj_ in formset.deleted_objects:
                    obj_.delete()

                order.total_amount = total
                order.save(update_fields=['total_amount'])

            messages.success(request, f'Заказ #{order.id} создан, сумма {total} ₽.')
            return redirect('order_detail', pk=order.id)
    else:
        form = OrderCreateForm()
        formset = OrderItemFormSet(instance=Order())

    return render(request, 'core/orders/form.html', {
        'form': form, 'formset': formset,
    })


@role_required(*ROLE_ENGINEERS)
def order_set_status(request, pk):
    obj = get_object_or_404(Order, pk=pk)
    if request.method != 'POST':
        return redirect('order_detail', pk=pk)
    form = OrderStatusForm(request.POST)
    if not form.is_valid():
        messages.error(request, 'Некорректные данные формы.')
        return redirect('order_detail', pk=pk)

    new_status = form.cleaned_data['status']
    payment_type = form.cleaned_data.get('payment_type') or None

    with transaction.atomic():
        obj.status = new_status
        if payment_type:
            obj.payment_type = payment_type
        if new_status == OrderStatus.DONE and obj.finished_at is None:
            obj.finished_at = _now()
        obj.save(update_fields=['status', 'payment_type', 'finished_at'])
    messages.success(request, f'Статус заказа изменён на «{obj.get_status_display()}».')
    return redirect('order_detail', pk=pk)



@role_required(*ROLE_WASH)
def wash_dashboard(request):
    employee = _get_employee(request.user)
    open_shifts = WashShift.objects.filter(status=WashShiftStatus.OPEN).select_related(
        'azs', 'employee'
    )
    if not is_manager(request.user) and employee is not None:
        open_shifts = open_shifts.filter(employee=employee)
    recent = WashShift.objects.filter(
        status=WashShiftStatus.CLOSED
    ).select_related('azs', 'employee').order_by('-closed_at')[:20]
    return render(request, 'core/wash/dashboard.html', {
        'open_shifts': open_shifts,
        'recent_shifts': recent,
    })


@role_required(*ROLE_WASH)
def wash_shift_open(request):
    employee = _get_employee(request.user)
    if request.method == 'POST':
        form = WashShiftOpenForm(request.POST)
        if form.is_valid():
            shift = form.save(commit=False)
            assignee = employee or Employee.objects.filter(
                role=EmployeeRole.WASH_OPERATOR
            ).first() or Employee.objects.first()
            shift.employee = assignee
            shift.opened_at = _now()
            shift.status = WashShiftStatus.OPEN
            shift.save()
            messages.success(request, f'Смена #{shift.id} открыта.')
            return redirect('wash_shift_detail', pk=shift.id)
    else:
        initial = {}
        if employee is not None:
            initial['azs'] = employee.azs_id
        form = WashShiftOpenForm(initial=initial)
    return render(request, 'core/wash/open_shift.html', {'form': form})


@role_required(*ROLE_WASH)
def wash_shift_detail(request, pk):
    shift = get_object_or_404(
        WashShift.objects.select_related('azs', 'employee'), pk=pk,
    )
    employee = _get_employee(request.user)
    is_owner_of_shift = is_manager(request.user) or (
        employee is not None and shift.employee_id == employee.id
    )

    program_form = WashProgramForm()
    payment_form = ShiftPaymentForm()

    if request.method == 'POST' and is_owner_of_shift and shift.status == WashShiftStatus.OPEN:
        action = request.POST.get('action')
        if action == 'add_program':
            program_form = WashProgramForm(request.POST)
            if program_form.is_valid():
                p = program_form.save(commit=False)
                p.shift = shift
                p.started_at = _now()
                p.save()
                messages.success(request, 'Операция добавлена.')
                return redirect('wash_shift_detail', pk=pk)
        elif action == 'add_payment':
            payment_form = ShiftPaymentForm(request.POST)
            if payment_form.is_valid():
                p = payment_form.save(commit=False)
                p.shift = shift
                p.paid_at = _now()
                p.save()
                messages.success(request, 'Платёж добавлен.')
                return redirect('wash_shift_detail', pk=pk)

    programs = shift.programs.order_by('-started_at')
    payments = shift.payments.order_by('-paid_at')
    totals = {
        'programs_total': programs.aggregate(
            t=Coalesce(Sum('amount'), Value(Decimal('0')))
        )['t'],
        'payments_total': payments.aggregate(
            t=Coalesce(Sum('amount'), Value(Decimal('0')))
        )['t'],
        'cash': payments.filter(payment_type='наличные').aggregate(
            t=Coalesce(Sum('amount'), Value(Decimal('0')))
        )['t'],
        'card': payments.filter(payment_type='карта').aggregate(
            t=Coalesce(Sum('amount'), Value(Decimal('0')))
        )['t'],
    }
    return render(request, 'core/wash/shift_detail.html', {
        'shift': shift,
        'programs': programs,
        'payments': payments,
        'program_form': program_form,
        'payment_form': payment_form,
        'is_owner_of_shift': is_owner_of_shift,
        'totals': totals,
    })


@role_required(*ROLE_WASH)
def wash_shift_close(request, pk):
    shift = get_object_or_404(WashShift, pk=pk)
    employee = _get_employee(request.user)
    if not is_manager(request.user) and (employee is None or shift.employee_id != employee.id):
        raise PermissionDenied('Нельзя закрыть чужую смену.')
    if shift.status != WashShiftStatus.OPEN:
        messages.error(request, 'Смена уже закрыта.')
        return redirect('wash_shift_detail', pk=pk)
    shift.status = WashShiftStatus.CLOSED
    shift.closed_at = _now()
    shift.save(update_fields=['status', 'closed_at'])
    messages.success(request, f'Смена #{shift.id} закрыта.')
    return redirect('wash_shift_detail', pk=pk)



@role_required(*ROLE_STORE)
def warehouse_dashboard(request):
    consumables = Consumable.objects.order_by('title')
    low_stock_filter = request.GET.get('low') == '1'
    if low_stock_filter:
        consumables = consumables.filter(qty_current__lte=F('qty_min'))

    recent_supplies = Supply.objects.select_related(
        'employee'
    ).order_by('-created_at')[:15]
    recent_writeoffs = WriteOff.objects.select_related(
        'consumable', 'request',
    ).order_by('-occurred_at')[:15]

    return render(request, 'core/warehouse/dashboard.html', {
        'consumables': consumables,
        'recent_supplies': recent_supplies,
        'recent_writeoffs': recent_writeoffs,
        'low_stock_filter': low_stock_filter,
    })


@login_required
def reports(request):
    if not is_manager(request.user):
        raise PermissionDenied('Отчёты доступны только менеджеру.')

    period = request.GET.get('period', '30')
    try:
        days = max(1, min(365, int(period)))
    except (TypeError, ValueError):
        days = 30
    since = date.today() - timedelta(days=days)

    revenue_by_azs = (
        Order.objects.filter(status=OrderStatus.DONE, finished_at__date__gte=since)
        .values('tire_service__azs__name')
        .annotate(
            revenue=Coalesce(Sum('total_amount'), Value(Decimal('0'))),
            orders=Count('id'),
        )
        .order_by('-revenue')
    )

    employee_rating = (
        Order.objects.filter(status=OrderStatus.DONE, finished_at__date__gte=since)
        .values('assignee__name', 'assignee__role')
        .annotate(
            revenue=Coalesce(Sum('total_amount'), Value(Decimal('0'))),
            orders=Count('id'),
        )
        .exclude(assignee__name__isnull=True)
        .order_by('-revenue')[:15]
    )

    request_stats = (
        Request.objects.filter(created_at__date__gte=since)
        .values('status')
        .annotate(n=Count('id'))
        .order_by('status')
    )

    consumable_top = (
        WriteOff.objects.filter(occurred_at__date__gte=since)
        .values('consumable__title', 'consumable__unit')
        .annotate(qty=Coalesce(Sum('quantity'), Value(0, output_field=IntegerField())))
        .order_by('-qty')[:10]
    )

    wash_revenue = (
        ShiftPayment.objects.filter(paid_at__date__gte=since)
        .annotate(d=TruncDate('paid_at'))
        .values('d')
        .annotate(total=Sum('amount'))
        .order_by('d')
    )

    return render(request, 'core/reports.html', {
        'days': days,
        'since': since,
        'revenue_by_azs': revenue_by_azs,
        'employee_rating': employee_rating,
        'request_stats': request_stats,
        'consumable_top': consumable_top,
        'wash_revenue': wash_revenue,
    })


@login_required
def clients_search(request):
    q = request.GET.get('q', '').strip()
    qs = Client.objects.all()
    if q:
        qs = qs.filter(
            Q(name__icontains=q) | Q(phone__icontains=q)
            | Q(car_number__icontains=q) | Q(car_model__icontains=q)
        )
    qs = qs.annotate(orders_count=Count('orders')).order_by('name')
    return render(request, 'core/clients/search.html', {
        'clients': qs[:200], 'q': q,
    })


@login_required
def client_detail(request, pk):
    client = get_object_or_404(Client, pk=pk)
    orders = (
        client.orders.select_related('tire_service', 'tire_service__azs')
        .prefetch_related('tire_storage')
        .order_by('-created_at')
    )
    return render(request, 'core/clients/detail.html', {
        'client': client, 'orders': orders,
    })
