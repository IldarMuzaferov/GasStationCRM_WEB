from core.permissions import get_user_role, get_user_azs


def user_role(request):
    user = getattr(request, 'user', None)
    if user is None or not user.is_authenticated:
        return {'user_role': None, 'user_azs': None}
    return {
        'user_role': get_user_role(user),
        'user_azs': get_user_azs(user),
    }
