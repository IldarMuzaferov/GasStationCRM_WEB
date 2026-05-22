
from django.contrib import admin

from core.models import (
    Attachment, Azs, Client, Consumable, Employee, Equipment, Order,
    OrderItem, Request, ShiftPayment, StatusHistory, Supply, SupplyItem,
    TireService, TireStorage, UserProfile, WashProgram, WashShift,
    WorkType, WriteOff,
)


admin.site.site_header = 'CRM сети АЗС «Север»'
admin.site.site_title = 'CRM АЗС'
admin.site.index_title = 'Управление данными'



# Инлайны


class OrderItemInline(admin.TabularInline):
    model = OrderItem
    extra = 0
    fields = ('work_type', 'quantity', 'unit_price', 'line_total')


class TireStorageInline(admin.TabularInline):
    model = TireStorage
    extra = 0


class SupplyItemInline(admin.TabularInline):
    model = SupplyItem
    extra = 0
    fields = ('consumable', 'quantity', 'unit_price')


class AttachmentInline(admin.TabularInline):
    model = Attachment
    extra = 0
    fields = ('file_path', 'uploaded_at')
    readonly_fields = ('uploaded_at',)


class StatusHistoryInline(admin.TabularInline):
    model = StatusHistory
    extra = 0
    fields = ('status_before', 'status_after', 'changed_at')
    readonly_fields = ('changed_at',)


class ShiftPaymentInline(admin.TabularInline):
    model = ShiftPayment
    extra = 0


class WashProgramInline(admin.TabularInline):
    model = WashProgram
    extra = 0



# ModelAdmin

@admin.register(Azs)
class AzsAdmin(admin.ModelAdmin):
    list_display = ('id', 'name', 'city', 'address')
    list_filter = ('city',)
    search_fields = ('name', 'city', 'address')


@admin.register(Client)
class ClientAdmin(admin.ModelAdmin):
    list_display = ('id', 'name', 'phone', 'car_number', 'car_model', 'registered_at')
    search_fields = ('name', 'phone', 'car_number', 'car_model')
    date_hierarchy = 'registered_at'


@admin.register(Consumable)
class ConsumableAdmin(admin.ModelAdmin):
    list_display = ('id', 'title', 'unit', 'qty_current', 'qty_min', 'qty_max', 'is_low')
    list_filter = ('unit',)
    search_fields = ('title',)

    @admin.display(boolean=True, description='Низкий остаток')
    def is_low(self, obj):
        return obj.is_low


@admin.register(WorkType)
class WorkTypeAdmin(admin.ModelAdmin):
    list_display = ('id', 'title', 'base_price')
    search_fields = ('title', 'description')


@admin.register(Employee)
class EmployeeAdmin(admin.ModelAdmin):
    list_display = ('id', 'name', 'role', 'azs', 'phone', 'salary', 'registered_at')
    list_filter = ('role', 'azs')
    search_fields = ('name', 'phone')
    autocomplete_fields = ('azs',)


@admin.register(TireService)
class TireServiceAdmin(admin.ModelAdmin):
    list_display = ('id', 'name', 'azs', 'status', 'phone')
    list_filter = ('status', 'azs')
    search_fields = ('name', 'phone')
    autocomplete_fields = ('azs',)


@admin.register(Equipment)
class EquipmentAdmin(admin.ModelAdmin):
    list_display = (
        'id', 'name', 'tire_service', 'type', 'status',
        'serial_number', 'next_service_date',
    )
    list_filter = ('type', 'status', 'tire_service')
    search_fields = ('name', 'serial_number')


@admin.register(Request)
class RequestAdmin(admin.ModelAdmin):
    list_display = (
        'id', 'type', 'priority', 'status',
        'requester', 'assignee', 'created_at', 'finished_at',
    )
    list_filter = ('status', 'priority', 'type', 'requester__azs')
    search_fields = ('description', 'assignee_comment')
    date_hierarchy = 'created_at'
    inlines = [AttachmentInline, StatusHistoryInline]
    raw_id_fields = ('requester', 'assignee')


@admin.register(Attachment)
class AttachmentAdmin(admin.ModelAdmin):
    list_display = ('id', 'request', 'file_path', 'uploaded_at')
    search_fields = ('file_path',)


@admin.register(StatusHistory)
class StatusHistoryAdmin(admin.ModelAdmin):
    list_display = ('id', 'request', 'status_before', 'status_after', 'changed_at')
    list_filter = ('status_after',)


@admin.register(WriteOff)
class WriteOffAdmin(admin.ModelAdmin):
    list_display = ('id', 'consumable', 'request', 'quantity', 'occurred_at')
    list_filter = ('consumable',)
    date_hierarchy = 'occurred_at'


@admin.register(Supply)
class SupplyAdmin(admin.ModelAdmin):
    list_display = (
        'id', 'invoice_number', 'supplier', 'employee',
        'status', 'created_at', 'arrived_at',
    )
    list_filter = ('status', 'supplier')
    search_fields = ('invoice_number', 'supplier')
    date_hierarchy = 'created_at'
    inlines = [SupplyItemInline]


@admin.register(SupplyItem)
class SupplyItemAdmin(admin.ModelAdmin):
    list_display = ('id', 'supply', 'consumable', 'quantity', 'unit_price')
    list_filter = ('consumable',)


@admin.register(Order)
class OrderAdmin(admin.ModelAdmin):
    list_display = (
        'id', 'client', 'tire_service', 'assignee',
        'status', 'total_amount', 'payment_type', 'created_at',
    )
    list_filter = ('status', 'payment_type', 'tire_service')
    search_fields = ('client__name', 'client__car_number', 'comment')
    date_hierarchy = 'created_at'
    inlines = [OrderItemInline, TireStorageInline]
    raw_id_fields = ('client', 'assignee')


@admin.register(OrderItem)
class OrderItemAdmin(admin.ModelAdmin):
    list_display = ('id', 'order', 'work_type', 'quantity', 'unit_price', 'line_total')
    list_filter = ('work_type',)


@admin.register(TireStorage)
class TireStorageAdmin(admin.ModelAdmin):
    list_display = ('id', 'order', 'tire_count', 'location')
    search_fields = ('location',)


@admin.register(WashShift)
class WashShiftAdmin(admin.ModelAdmin):
    list_display = (
        'id', 'azs', 'employee', 'status', 'opened_at', 'closed_at',
    )
    list_filter = ('status', 'azs')
    date_hierarchy = 'opened_at'
    inlines = [WashProgramInline, ShiftPaymentInline]


@admin.register(ShiftPayment)
class ShiftPaymentAdmin(admin.ModelAdmin):
    list_display = ('id', 'shift', 'payment_type', 'amount', 'paid_at')
    list_filter = ('payment_type',)
    date_hierarchy = 'paid_at'


@admin.register(WashProgram)
class WashProgramAdmin(admin.ModelAdmin):
    list_display = ('id', 'shift', 'program_name', 'started_at', 'finished_at', 'amount')
    list_filter = ('program_name',)
    date_hierarchy = 'started_at'


@admin.register(UserProfile)
class UserProfileAdmin(admin.ModelAdmin):
    list_display = ('id', 'user', 'employee', 'role_view', 'azs_view')
    search_fields = ('user__username', 'employee__name')
    autocomplete_fields = ('employee',)

    @admin.display(description='Роль')
    def role_view(self, obj):
        return obj.employee.get_role_display()

    @admin.display(description='АЗС')
    def azs_view(self, obj):
        return obj.employee.azs.name
