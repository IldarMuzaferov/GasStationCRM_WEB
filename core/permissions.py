
from functools import wraps

from django.contrib.auth.decorators import login_required
from django.core.exceptions import PermissionDenied

from core.models import EmployeeRole


# Группы ролей для удобства проверок
ROLE_MANAGER = {EmployeeRole.MANAGER}
ROLE_OWNER = {EmployeeRole.OWNER}
ROLE_ENGINEERS = {EmployeeRole.STATION_WORKER, EmployeeRole.TIRE_MASTER}
ROLE_WASH = {EmployeeRole.WASH_OPERATOR}
ROLE_STORE = {EmployeeRole.STOREKEEPER}

ALL_ROLES = (
    ROLE_MANAGER | ROLE_OWNER | ROLE_ENGINEERS | ROLE_WASH | ROLE_STORE
)


def get_user_role(user) -> str | None:
    if user is None or not user.is_authenticated:
        return None
    if user.is_superuser:
        return EmployeeRole.MANAGER.value
    profile = getattr(user, 'profile', None)
    if profile is None:
        return None
    return profile.role


def get_user_azs(user):
    """Вернуть АЗС, к которой привязан сотрудник (или None)."""
    if user is None or not user.is_authenticated:
        return None
    profile = getattr(user, 'profile', None)
    if profile is None:
        return None
    return profile.employee.azs


def is_manager(user) -> bool:
    return get_user_role(user) == EmployeeRole.MANAGER.value or (
        user.is_authenticated and user.is_superuser
    )


def role_required(*allowed_roles):
    allowed = {
        r.value if isinstance(r, EmployeeRole) else r for r in allowed_roles
    }

    def decorator(view_func):
        @wraps(view_func)
        @login_required
        def _wrapped(request, *args, **kwargs):
            role = get_user_role(request.user)
            if request.user.is_superuser or role == EmployeeRole.MANAGER.value:
                return view_func(request, *args, **kwargs)
            if role in allowed:
                return view_func(request, *args, **kwargs)
            raise PermissionDenied('Недостаточно прав для просмотра страницы.')

        return _wrapped

    return decorator
