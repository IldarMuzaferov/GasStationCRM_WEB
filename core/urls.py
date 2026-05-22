from django.urls import path

from core import views


urlpatterns = [
    path('', views.dashboard, name='dashboard'),

    path('requests/', views.requests_list, name='requests_list'),
    path('requests/new/', views.request_create, name='request_create'),
    path('requests/<int:pk>/', views.request_detail, name='request_detail'),
    path('requests/<int:pk>/take/', views.request_take, name='request_take'),
    path('requests/<int:pk>/finish/', views.request_finish, name='request_finish'),
    path('requests/<int:pk>/writeoff/', views.request_writeoff, name='request_writeoff'),

    path('orders/', views.orders_list, name='orders_list'),
    path('orders/new/', views.order_create, name='order_create'),
    path('orders/<int:pk>/', views.order_detail, name='order_detail'),
    path('orders/<int:pk>/status/', views.order_set_status, name='order_set_status'),

    path('wash/', views.wash_dashboard, name='wash_dashboard'),
    path('wash/shifts/<int:pk>/', views.wash_shift_detail, name='wash_shift_detail'),
    path('wash/shifts/<int:pk>/close/', views.wash_shift_close, name='wash_shift_close'),
    path('wash/shifts/open/', views.wash_shift_open, name='wash_shift_open'),

    path('warehouse/', views.warehouse_dashboard, name='warehouse_dashboard'),

    path('reports/', views.reports, name='reports'),

    path('clients/', views.clients_search, name='clients_search'),
    path('clients/<int:pk>/', views.client_detail, name='client_detail'),
]
