
from django.urls import path
from .views import *

urlpatterns = [
    path('register/', RegisterView.as_view(), name='register'),
    path('login/', LoginView.as_view(), name='login'),
    path('catagory/', CatagoryView.as_view(), name='catagory'),
    path('product/', ProductView.as_view(), name='product'),
    path('favarite/', FavoriteView.as_view(), name='favarite'),
    path('cartitem/', CartItemView.as_view(), name='cartitem'),
    path('order/', OrderView.as_view(), name='order'),
    path('slider/', SliderView.as_view(), name='slider'),
    path('profile/', UserProfileView.as_view(), name='profile'),
    
]