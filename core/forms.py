"""Формы для кастомных страниц CRM."""

from django import forms
from django.forms import inlineformset_factory

from core.models import (
    Consumable, Order, OrderItem, Request, RequestStatus, RequestType,
    ShiftPayment, Supply, SupplyItem, WashProgram, WashShift,
    WriteOff, Priority, OrderStatus,
)


class _BSMixin:
    """Подмешивает Bootstrap-классы ко всем виджетам формы."""

    def __init__(self, *args, **kwargs):
        super().__init__(*args, **kwargs)
        for field in self.fields.values():
            widget = field.widget
            if isinstance(widget, (forms.CheckboxInput, forms.CheckboxSelectMultiple)):
                widget.attrs.setdefault('class', 'form-check-input')
            elif isinstance(widget, (forms.Select, forms.SelectMultiple)):
                widget.attrs.setdefault('class', 'form-select')
            else:
                widget.attrs.setdefault('class', 'form-control')


class RequestCreateForm(_BSMixin, forms.ModelForm):
    """Создание заявки (для хозяина АЗС / менеджера)."""

    class Meta:
        model = Request
        fields = ('type', 'description', 'priority', 'deadline')
        widgets = {
            'description': forms.Textarea(attrs={'rows': 3}),
            'deadline': forms.DateTimeInput(
                attrs={'type': 'datetime-local'},
                format='%Y-%m-%dT%H:%M',
            ),
        }

    def __init__(self, *args, **kwargs):
        super().__init__(*args, **kwargs)
        # ввод даты в datetime-local требует локальный формат
        self.fields['deadline'].input_formats = ['%Y-%m-%dT%H:%M']


class RequestAssignFinishForm(_BSMixin, forms.Form):
    """Завершение заявки исполнителем — комментарий обязателен."""

    comment = forms.CharField(
        label='Комментарий исполнителя',
        widget=forms.Textarea(attrs={'rows': 3}),
        required=False,
    )


class WriteOffForm(_BSMixin, forms.Form):
    """Списание расходника по заявке."""

    consumable = forms.ModelChoiceField(
        label='Расходник',
        queryset=Consumable.objects.order_by('title'),
    )
    quantity = forms.IntegerField(label='Количество', min_value=1)


class OrderCreateForm(_BSMixin, forms.ModelForm):
    """Создание заказа шиномонтажа."""

    class Meta:
        model = Order
        fields = ('tire_service', 'client', 'comment')
        widgets = {
            'comment': forms.Textarea(attrs={'rows': 2}),
        }


class OrderItemForm(_BSMixin, forms.ModelForm):
    class Meta:
        model = OrderItem
        fields = ('work_type', 'quantity', 'unit_price')
        widgets = {
            'quantity': forms.NumberInput(attrs={'min': 1}),
            'unit_price': forms.NumberInput(attrs={'step': '0.01', 'min': 0}),
        }


OrderItemFormSet = inlineformset_factory(
    Order, OrderItem, form=OrderItemForm,
    fields=('work_type', 'quantity', 'unit_price'),
    extra=2, can_delete=True, min_num=1, validate_min=True,
)


class OrderStatusForm(_BSMixin, forms.Form):
    status = forms.ChoiceField(label='Новый статус', choices=OrderStatus.choices)
    payment_type = forms.ChoiceField(
        label='Способ оплаты',
        choices=[('', '—')] + list(Order._meta.get_field('payment_type').choices),
        required=False,
    )


class WashShiftOpenForm(_BSMixin, forms.ModelForm):
    """Открытие смены автомойки. Сотрудник подставляется автоматически."""

    class Meta:
        model = WashShift
        fields = ('azs',)


class WashProgramForm(_BSMixin, forms.ModelForm):
    class Meta:
        model = WashProgram
        fields = ('program_name', 'amount')
        widgets = {
            'amount': forms.NumberInput(attrs={'step': '0.01', 'min': 0}),
        }


class ShiftPaymentForm(_BSMixin, forms.ModelForm):
    class Meta:
        model = ShiftPayment
        fields = ('payment_type', 'amount')
        widgets = {
            'amount': forms.NumberInput(attrs={'step': '0.01', 'min': '0.01'}),
        }


class ConsumableForm(_BSMixin, forms.ModelForm):
    class Meta:
        model = Consumable
        fields = ('title', 'unit', 'qty_current', 'qty_min', 'qty_max')
