from django.contrib import admin
from .models import *
# Register your models here.
@admin.register(UserProfile)
class UserProfileAdmin(admin.ModelAdmin):
    list_display = ('user', 'profile_picture')
    search_fields = ('user__username',)
@admin.register(Slider)
class SliderAdmin(admin.ModelAdmin):
    list_display = ('id', 'title', 'subtitel','image', 'create_at')
    search_fields = ('title', 'subtitel')
@admin.register(Catagory)
class CatagoryAdmin(admin.ModelAdmin):
    list_display =('id','name','image','create_at',)
    search_fields = ('name',)
@admin.register(Product)
class ProductAdmin(admin.ModelAdmin):
    list_display = (
        'id',
        'name',
        'catagory',
        'sluge',
        'brand',
        'market_price',
        'selling_price',
        'stock',
        'short_description',   # এখানে custom method বসলো
        'create_at',
    )
    search_fields = ('name',)

    def short_description(self, obj):
        return obj.description[:50] + "..." if len(obj.description) > 50 else obj.description
    short_description.short_description = "Description"


@admin.register(Product_Image)
class ProductImageAdmin(admin.ModelAdmin):
    list_display=('name','image',)
    search_fields=('name',)

@admin.register(Favarite)
class FavariteAdmin(admin.ModelAdmin):
    list_display=('user','name','is_favarit',)
    search_fields=('user',)
@admin.register(Cart)
class CartAdmin(admin.ModelAdmin):
    list_display=('user',)

@admin.register(Cart_Item)
class CartItemAdmin(admin.ModelAdmin):
    list_display=('cart','product_name','quantity','price','is_checked','create_at')
    search_fields=('cart',)
@admin.register(Order)
class OrderAdmin(admin.ModelAdmin):
    list_display= ('user','order_number','total_amount','delivery','created_at',)
    search_fields=('user',)
@admin.register(OrderAddress)
class OrdarAddressAdmin(admin.ModelAdmin):
    list_display=('order','name','phone','street','city','zip_code',"country")
    search_fields=('name',)
@admin.register(OrderItem)
class OrderItemAdmin(admin.ModelAdmin):
    list_display=('order','product_name','quantity','price')
    search_fields=('order',)
# @admin.register(Payment)
# class PaymentAdmin(admin.ModelAdmin):
#     list_display=('order','payment_method','payment_id','amount_paid','payment_status','paid_at')
#     search_fields=('order',)
   
   
