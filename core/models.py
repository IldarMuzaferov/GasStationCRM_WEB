
from django.conf import settings
from django.db import models


# ENUM-типы PostgreSQL → Django choices



class EmployeeRole(models.TextChoices):
    OWNER = 'хозяин АЗС', 'Хозяин АЗС'
    MANAGER = 'менеджер', 'Менеджер'
    STATION_WORKER = 'сотрудник_азс', 'Сотрудник АЗС'
    TIRE_MASTER = 'мастер_шиномонтажа', 'Мастер шиномонтажа'
    WASH_OPERATOR = 'оператор_автомойки', 'Оператор автомойки'
    STOREKEEPER = 'кладовщик', 'Кладовщик'


class EquipmentStatus(models.TextChoices):
    OK = 'исправно', 'Исправно'
    NEEDS_MAINTENANCE = 'требует_обслуживания', 'Требует обслуживания'
    REPAIR = 'в_ремонте', 'В ремонте'
    DECOMMISSIONED = 'списано', 'Списано'


class EquipmentType(models.TextChoices):
    MACHINE = 'станок', 'Станок'
    BALANCER = 'балансировочный_стенд', 'Балансировочный стенд'
    JACK = 'домкрат', 'Домкрат'
    COMPRESSOR = 'компрессор', 'Компрессор'
    TOOL = 'инструмент', 'Инструмент'
    OTHER = 'прочее', 'Прочее'


class OrderStatus(models.TextChoices):
    NEW = 'новый', 'Новый'
    IN_PROGRESS = 'в_работе', 'В работе'
    DONE = 'выполнен', 'Выполнен'
    CANCELLED = 'отменен', 'Отменён'


class PaymentType(models.TextChoices):
    CASH = 'наличные', 'Наличные'
    CARD = 'карта', 'Карта'
    ONLINE = 'онлайн', 'Онлайн'


class Priority(models.TextChoices):
    LOW = 'низкий', 'Низкий'
    MEDIUM = 'средний', 'Средний'
    HIGH = 'высокий', 'Высокий'
    CRITICAL = 'критический', 'Критический'


class RequestStatus(models.TextChoices):
    NEW = 'новая', 'Новая'
    IN_PROGRESS = 'в_работе', 'В работе'
    DONE = 'выполнена', 'Выполнена'
    REJECTED = 'отклонена', 'Отклонена'
    CANCELLED = 'отменена', 'Отменена'


class RequestType(models.TextChoices):
    PLANNED = 'плановая', 'Плановая'
    UNPLANNED = 'внеплановая', 'Внеплановая'


class SupplyStatus(models.TextChoices):
    CREATED = 'создана', 'Создана'
    IN_TRANSIT = 'в_пути', 'В пути'
    RECEIVED = 'получена', 'Получена'
    CANCELLED = 'отменена', 'Отменена'


class TireServiceStatus(models.TextChoices):
    WORKING = 'работает', 'Работает'
    NOT_WORKING = 'не_работает', 'Не работает'
    PAUSED = 'на_паузе', 'На паузе'


class Unit(models.TextChoices):
    PCS = 'шт', 'шт'
    L = 'л', 'л'
    KG = 'кг', 'кг'
    M = 'м', 'м'
    KIT = 'комплект', 'комплект'


class WashProgramName(models.TextChoices):
    WATER = 'вода', 'Вода'
    FOAM = 'пена', 'Пена'
    COLOR_FOAM = 'цветная пена', 'Цветная пена'
    WAX = 'воск', 'Воск'
    VACUUM = 'пылесос', 'Пылесос'
    OSMOSIS = 'осмос', 'Осмос'


class WashShiftStatus(models.TextChoices):
    OPEN = 'открыта', 'Открыта'
    CLOSED = 'закрыта', 'Закрыта'


# Базовый класс для всех моделей существующих таблиц



class _ExistingTable(models.Model):
    """Абстрактный базовый класс: все таблицы дампа — managed=False."""

    class Meta:
        abstract = True
        managed = False


# Корневые таблицы



class Azs(_ExistingTable):
    id = models.AutoField(primary_key=True, db_column='ид_азс')
    name = models.CharField(max_length=150, db_column='название')
    city = models.CharField(max_length=100, db_column='город')
    address = models.CharField(max_length=255, db_column='адрес')

    class Meta(_ExistingTable.Meta):
        db_table = 'АЗС'
        verbose_name = 'АЗС'
        verbose_name_plural = 'АЗС'
        ordering = ['city', 'name']

    def __str__(self) -> str:
        return f'{self.name} ({self.city})'


class Client(_ExistingTable):
    id = models.AutoField(primary_key=True, db_column='ид_клиента')
    name = models.CharField(max_length=150, db_column='имя')
    phone = models.CharField(max_length=20, db_column='телефон')
    car_number = models.CharField(max_length=20, db_column='номер_авто')
    car_model = models.CharField(max_length=100, db_column='модель_авто')
    registered_at = models.DateTimeField(db_column='дата_регистрации')

    class Meta(_ExistingTable.Meta):
        db_table = 'КЛИЕНТЫ'
        verbose_name = 'Клиент'
        verbose_name_plural = 'Клиенты'
        ordering = ['-registered_at']

    def __str__(self) -> str:
        return f'{self.name} — {self.car_number}'


class Consumable(_ExistingTable):
    id = models.AutoField(primary_key=True, db_column='ид_расходника')
    title = models.CharField(max_length=150, db_column='наименование')
    unit = models.CharField(max_length=20, choices=Unit.choices, db_column='единица_измерения')
    qty_current = models.IntegerField(db_column='кол_текущее')
    qty_min = models.IntegerField(db_column='кол_минимальный')
    qty_max = models.IntegerField(db_column='кол_максимальный')

    class Meta(_ExistingTable.Meta):
        db_table = 'РАСХОДНИКИ'
        verbose_name = 'Расходник'
        verbose_name_plural = 'Расходники'
        ordering = ['title']

    def __str__(self) -> str:
        return f'{self.title} ({self.qty_current} {self.unit})'

    @property
    def is_low(self) -> bool:
        return self.qty_current <= self.qty_min


class WorkType(_ExistingTable):
    id = models.AutoField(primary_key=True, db_column='ид')
    title = models.CharField(max_length=150, db_column='название')
    description = models.TextField(blank=True, null=True, db_column='описание')
    base_price = models.DecimalField(
        max_digits=12, decimal_places=2, db_column='базовая_цена'
    )

    class Meta(_ExistingTable.Meta):
        db_table = 'ВИДЫ_РАБОТ'
        verbose_name = 'Вид работ'
        verbose_name_plural = 'Виды работ'
        ordering = ['title']

    def __str__(self) -> str:
        return f'{self.title} ({self.base_price} ₽)'



# Сотрудники и шиномонтаж

class Employee(_ExistingTable):
    id = models.AutoField(primary_key=True, db_column='ид_сотрудника')
    telegram_id = models.BigIntegerField(blank=True, null=True, db_column='ид_телеграм')
    name = models.CharField(max_length=150, db_column='имя')
    role = models.CharField(max_length=32, choices=EmployeeRole.choices, db_column='роль')
    phone = models.CharField(max_length=20, blank=True, null=True, db_column='телефон')
    salary = models.DecimalField(max_digits=12, decimal_places=2, db_column='зарплата')
    azs = models.ForeignKey(
        Azs, on_delete=models.PROTECT, related_name='employees',
        db_column='ид_азс', verbose_name='АЗС',
    )
    registered_at = models.DateTimeField(db_column='дата_регистрации')

    class Meta(_ExistingTable.Meta):
        db_table = 'СОТРУДНИКИ'
        verbose_name = 'Сотрудник'
        verbose_name_plural = 'Сотрудники'
        ordering = ['name']

    def __str__(self) -> str:
        return f'{self.name} — {self.get_role_display()}'


class TireService(_ExistingTable):
    id = models.AutoField(primary_key=True, db_column='ид_шиномонтажа')
    azs = models.ForeignKey(
        Azs, on_delete=models.PROTECT, related_name='tire_services', db_column='ид_азс',
    )
    name = models.CharField(max_length=150, db_column='название')
    status = models.CharField(
        max_length=20, choices=TireServiceStatus.choices, db_column='статус',
    )
    phone = models.CharField(max_length=20, blank=True, null=True, db_column='телефон')

    class Meta(_ExistingTable.Meta):
        db_table = 'ШИНОМОНТАЖ'
        verbose_name = 'Шиномонтаж'
        verbose_name_plural = 'Шиномонтажи'
        ordering = ['name']

    def __str__(self) -> str:
        return f'{self.name} ({self.azs.name})'


class Equipment(_ExistingTable):
    id = models.AutoField(primary_key=True, db_column='ид_оборудования')
    tire_service = models.ForeignKey(
        TireService, on_delete=models.PROTECT, related_name='equipment',
        db_column='ид_шиномонтажа',
    )
    name = models.CharField(max_length=150, db_column='название')
    type = models.CharField(max_length=32, choices=EquipmentType.choices, db_column='тип')
    status = models.CharField(
        max_length=32, choices=EquipmentStatus.choices, db_column='статус',
    )
    serial_number = models.CharField(max_length=100, db_column='серийный_номер')
    purchase_date = models.DateField(blank=True, null=True, db_column='дата_покупки')
    next_service_date = models.DateField(
        blank=True, null=True, db_column='дата_следующего_обслуживания',
    )

    class Meta(_ExistingTable.Meta):
        db_table = 'ОБОРУДОВАНИЕ'
        verbose_name = 'Оборудование'
        verbose_name_plural = 'Оборудование'
        ordering = ['name']

    def __str__(self) -> str:
        return f'{self.name} (S/N {self.serial_number})'



# Заявки и связанное


class Request(_ExistingTable):
    id = models.AutoField(primary_key=True, db_column='ид_заявки')
    requester = models.ForeignKey(
        Employee, on_delete=models.PROTECT, related_name='requests_filed',
        db_column='ид_заявителя', verbose_name='Заявитель',
    )
    assignee = models.ForeignKey(
        Employee, on_delete=models.SET_NULL, blank=True, null=True,
        related_name='requests_assigned', db_column='ид_исполнителя',
        verbose_name='Исполнитель',
    )
    type = models.CharField(max_length=20, choices=RequestType.choices, db_column='тип')
    description = models.TextField(db_column='описание')
    priority = models.CharField(
        max_length=20, choices=Priority.choices, db_column='приоритет',
    )
    status = models.CharField(
        max_length=20, choices=RequestStatus.choices, db_column='статус',
    )
    created_at = models.DateTimeField(db_column='дата_создания')
    deadline = models.DateTimeField(blank=True, null=True, db_column='срок_выполнения')
    started_at = models.DateTimeField(blank=True, null=True, db_column='дата_начала')
    finished_at = models.DateTimeField(blank=True, null=True, db_column='дата_завершения')
    assignee_comment = models.TextField(
        blank=True, null=True, db_column='комментарий_исполнителя',
    )

    class Meta(_ExistingTable.Meta):
        db_table = 'ЗАЯВКИ'
        verbose_name = 'Заявка'
        verbose_name_plural = 'Заявки'
        ordering = ['-created_at']

    def __str__(self) -> str:
        return f'Заявка #{self.id} — {self.get_status_display()}'


class Attachment(_ExistingTable):
    id = models.AutoField(primary_key=True, db_column='ид_вложения')
    request = models.ForeignKey(
        Request, on_delete=models.CASCADE, related_name='attachments',
        db_column='ид_заявки',
    )
    file_path = models.TextField(db_column='путь_к_файлу')
    uploaded_at = models.DateTimeField(db_column='дата_загрузки')

    class Meta(_ExistingTable.Meta):
        db_table = 'ВЛОЖЕНИЯ'
        verbose_name = 'Вложение'
        verbose_name_plural = 'Вложения'
        ordering = ['-uploaded_at']

    def __str__(self) -> str:
        return f'Вложение к заявке #{self.request_id}'


class StatusHistory(_ExistingTable):
    id = models.AutoField(primary_key=True, db_column='ид_записи')
    request = models.ForeignKey(
        Request, on_delete=models.CASCADE, related_name='status_history',
        db_column='ид_заявки',
    )
    status_before = models.CharField(
        max_length=20, choices=RequestStatus.choices,
        blank=True, null=True, db_column='статус_до',
    )
    status_after = models.CharField(
        max_length=20, choices=RequestStatus.choices, db_column='статус_после',
    )
    changed_at = models.DateTimeField(db_column='дата_изменения')

    class Meta(_ExistingTable.Meta):
        db_table = 'ИСТОРИЯ_СТАТУСОВ'
        verbose_name = 'История статуса'
        verbose_name_plural = 'История статусов'
        ordering = ['-changed_at']

    def __str__(self) -> str:
        return f'#{self.request_id}: {self.status_before or "—"} → {self.status_after}'


class WriteOff(_ExistingTable):
    id = models.AutoField(primary_key=True, db_column='ид_списания')
    consumable = models.ForeignKey(
        Consumable, on_delete=models.PROTECT, related_name='write_offs',
        db_column='ид_расходника',
    )
    request = models.ForeignKey(
        Request, on_delete=models.CASCADE, related_name='write_offs',
        db_column='ид_заявки',
    )
    quantity = models.IntegerField(db_column='количество')
    occurred_at = models.DateTimeField(db_column='дата_и_время')

    class Meta(_ExistingTable.Meta):
        db_table = 'СПИСАНИЯ'
        verbose_name = 'Списание'
        verbose_name_plural = 'Списания'
        ordering = ['-occurred_at']

    def __str__(self) -> str:
        return f'{self.consumable.title} ×{self.quantity}'



# Поставки
class Supply(_ExistingTable):
    id = models.AutoField(primary_key=True, db_column='ид_поставки')
    employee = models.ForeignKey(
        Employee, on_delete=models.PROTECT, related_name='supplies',
        db_column='ид_сотрудника', verbose_name='Принял',
    )
    invoice_number = models.CharField(max_length=50, db_column='номер_накладной')
    supplier = models.CharField(max_length=150, db_column='поставщик')
    created_at = models.DateTimeField(db_column='дата_создания')
    arrived_at = models.DateTimeField(blank=True, null=True, db_column='дата_поступления')
    status = models.CharField(
        max_length=20, choices=SupplyStatus.choices, db_column='статус',
    )
    comment = models.TextField(blank=True, null=True, db_column='комментарий')

    class Meta(_ExistingTable.Meta):
        db_table = 'ПОСТАВКИ'
        verbose_name = 'Поставка'
        verbose_name_plural = 'Поставки'
        ordering = ['-created_at']

    def __str__(self) -> str:
        return f'Накладная {self.invoice_number} — {self.supplier}'


class SupplyItem(_ExistingTable):
    id = models.AutoField(primary_key=True, db_column='ид_позиции')
    supply = models.ForeignKey(
        Supply, on_delete=models.CASCADE, related_name='items',
        db_column='ид_поставки',
    )
    consumable = models.ForeignKey(
        Consumable, on_delete=models.PROTECT, related_name='supply_items',
        db_column='ид_расходника',
    )
    quantity = models.IntegerField(db_column='количество')
    unit_price = models.DecimalField(
        max_digits=12, decimal_places=2, db_column='цена_за_единицу',
    )

    class Meta(_ExistingTable.Meta):
        db_table = 'ПОЗИЦИИ_ПОСТАВКИ'
        verbose_name = 'Позиция поставки'
        verbose_name_plural = 'Позиции поставки'

    def __str__(self) -> str:
        return f'{self.consumable.title} ×{self.quantity}'

    @property
    def total(self):
        return self.quantity * self.unit_price



# Заказы шиномонтажа

class Order(_ExistingTable):
    id = models.AutoField(primary_key=True, db_column='ид_заказа')
    tire_service = models.ForeignKey(
        TireService, on_delete=models.PROTECT, related_name='orders',
        db_column='ид_шиномонтажа',
    )
    assignee = models.ForeignKey(
        Employee, on_delete=models.SET_NULL, blank=True, null=True,
        related_name='orders_assigned', db_column='ид_исполнителя',
        verbose_name='Исполнитель',
    )
    client = models.ForeignKey(
        Client, on_delete=models.PROTECT, related_name='orders',
        db_column='ид_клиента',
    )
    status = models.CharField(
        max_length=20, choices=OrderStatus.choices, db_column='статус',
    )
    total_amount = models.DecimalField(
        max_digits=12, decimal_places=2, db_column='итоговая_сумма',
    )
    payment_type = models.CharField(
        max_length=20, choices=PaymentType.choices,
        blank=True, null=True, db_column='тип_оплаты',
    )
    comment = models.TextField(blank=True, null=True, db_column='комментарий')
    created_at = models.DateTimeField(db_column='дата_создания')
    finished_at = models.DateTimeField(blank=True, null=True, db_column='дата_завершения')

    class Meta(_ExistingTable.Meta):
        db_table = 'ЗАКАЗЫ'
        verbose_name = 'Заказ'
        verbose_name_plural = 'Заказы'
        ordering = ['-created_at']

    def __str__(self) -> str:
        return f'Заказ #{self.id} — {self.client.name}'


class OrderItem(_ExistingTable):
    id = models.AutoField(primary_key=True, db_column='ид_позиции')
    order = models.ForeignKey(
        Order, on_delete=models.CASCADE, related_name='items',
        db_column='ид_заказа',
    )
    work_type = models.ForeignKey(
        WorkType, on_delete=models.PROTECT, related_name='order_items',
        db_column='ид_вида_работы',
    )
    quantity = models.IntegerField(db_column='количество')
    unit_price = models.DecimalField(
        max_digits=12, decimal_places=2, db_column='цена_за_единицу',
    )
    line_total = models.DecimalField(
        max_digits=12, decimal_places=2, db_column='сумма_позиции',
    )

    class Meta(_ExistingTable.Meta):
        db_table = 'ПОЗИЦИИ_ЗАКАЗА'
        verbose_name = 'Позиция заказа'
        verbose_name_plural = 'Позиции заказа'

    def __str__(self) -> str:
        return f'{self.work_type.title} ×{self.quantity}'


class TireStorage(_ExistingTable):
    id = models.AutoField(primary_key=True, db_column='ид_записи')
    order = models.ForeignKey(
        Order, on_delete=models.CASCADE, related_name='tire_storage',
        db_column='ид_заказа',
    )
    tire_count = models.IntegerField(db_column='количество_шин')
    location = models.CharField(max_length=100, db_column='место_хранения')

    class Meta(_ExistingTable.Meta):
        db_table = 'ХРАНЕНИЕ_ШИН'
        verbose_name = 'Хранение шин'
        verbose_name_plural = 'Хранение шин'

    def __str__(self) -> str:
        return f'Заказ #{self.order_id}: {self.tire_count} шт. — {self.location}'



# Автомойка
class WashShift(_ExistingTable):
    id = models.AutoField(primary_key=True, db_column='ид_смены')
    azs = models.ForeignKey(
        Azs, on_delete=models.PROTECT, related_name='wash_shifts', db_column='ид_азс',
    )
    employee = models.ForeignKey(
        Employee, on_delete=models.PROTECT, related_name='wash_shifts',
        db_column='ид_сотрудника', verbose_name='Оператор',
    )
    opened_at = models.DateTimeField(db_column='время_открытия')
    closed_at = models.DateTimeField(blank=True, null=True, db_column='время_закрытия')
    status = models.CharField(
        max_length=20, choices=WashShiftStatus.choices, db_column='статус',
    )

    class Meta(_ExistingTable.Meta):
        db_table = 'СМЕНА_АВТОМОЙКИ'
        verbose_name = 'Смена автомойки'
        verbose_name_plural = 'Смены автомойки'
        ordering = ['-opened_at']

    def __str__(self) -> str:
        return f'Смена #{self.id} ({self.azs.name})'


class ShiftPayment(_ExistingTable):
    id = models.AutoField(primary_key=True, db_column='ид_платежа')
    shift = models.ForeignKey(
        WashShift, on_delete=models.CASCADE, related_name='payments',
        db_column='ид_смены',
    )
    payment_type = models.CharField(
        max_length=20, choices=PaymentType.choices, db_column='способ_оплаты',
    )
    amount = models.DecimalField(max_digits=12, decimal_places=2, db_column='сумма')
    paid_at = models.DateTimeField(db_column='дата_и_время')

    class Meta(_ExistingTable.Meta):
        db_table = 'ПЛАТЕЖИ_СМЕНЫ'
        verbose_name = 'Платёж смены'
        verbose_name_plural = 'Платежи смены'
        ordering = ['-paid_at']

    def __str__(self) -> str:
        return f'{self.amount} ₽ ({self.get_payment_type_display()})'


class WashProgram(_ExistingTable):
    id = models.AutoField(primary_key=True, db_column='ид_операции')
    shift = models.ForeignKey(
        WashShift, on_delete=models.CASCADE, related_name='programs',
        db_column='ид_смены',
    )
    program_name = models.CharField(
        max_length=20, choices=WashProgramName.choices, db_column='название_программы',
    )
    started_at = models.DateTimeField(db_column='время_начала')
    finished_at = models.DateTimeField(blank=True, null=True, db_column='время_завершения')
    amount = models.DecimalField(max_digits=12, decimal_places=2, db_column='сумма')

    class Meta(_ExistingTable.Meta):
        db_table = 'ПРОГРАММЫ_МОЙКИ'
        verbose_name = 'Программа мойки'
        verbose_name_plural = 'Программы мойки'
        ordering = ['-started_at']

    def __str__(self) -> str:
        return f'{self.get_program_name_display()} — {self.amount} ₽'



# Связь Django auth_user связан с СОТРУДНИКИ

class UserProfile(models.Model):
    user = models.OneToOneField(
        settings.AUTH_USER_MODEL,
        on_delete=models.CASCADE,
        related_name='profile',
    )
    employee = models.ForeignKey(
        Employee,
        on_delete=models.PROTECT,
        related_name='user_profiles',
        verbose_name='Сотрудник',
    )

    class Meta:
        verbose_name = 'Профиль пользователя'
        verbose_name_plural = 'Профили пользователей'

    def __str__(self) -> str:
        return f'{self.user.username} → {self.employee.name}'

    @property
    def role(self) -> str:
        return self.employee.role

    @property
    def azs_id(self) -> int:
        return self.employee.azs_id
