from django.utils import timezone
from django.db import models
from django.contrib.auth.models import User

# Create your models here.
# profile model
class UserProfile(models.Model):
    user = models.OneToOneField(User, on_delete=models.CASCADE)
    profile_picture = models.ImageField(upload_to='profile_pictures/', blank=True, null=True)
# slider model
class Slider(models.Model):
    image = models.ImageField(upload_to="slider_image/", blank=True, null=True)
    title = models.CharField(max_length=100, blank=True, null=True)
    subtitel = models.CharField(max_length=100,blank=True, null=True)
    create_at = models.DateTimeField(auto_now_add=True)

    def __str__(self):
        return self.title
# catgory model
class Catagory(models.Model):
    name=models.CharField(max_length=100,unique=True)
    image=models.ImageField(upload_to="catagory_image/", null=True)
    create_at = models.DateTimeField(auto_now_add=True)
    def __str__(self):
        return self.name
# product model
class Product(models.Model):
    name=models.CharField(max_length=150,unique=True)
    catagory=models.ForeignKey(Catagory,on_delete=models.CASCADE,related_name="products")
    sluge=models.SlugField(unique=True,max_length=13)
    brand=models.CharField(max_length=100,null=True,blank=True)
    market_price = models.DecimalField(max_digits=10, decimal_places=2)
    selling_price = models.DecimalField(max_digits=10, decimal_places=2)
    stock=models.PositiveIntegerField(default=0)
    description=models.TextField(blank=True,null=True)
    create_at=models.DateTimeField(auto_now_add=True)
    reating=models.FloatField(default=0)
    def __str__(self):
        return self.name
    

# product Image
class Product_Image(models.Model):
    name = models.ForeignKey(Product, on_delete=models.CASCADE, related_name='images')
    image=models.ImageField(upload_to="products/", blank=True, null=True)

# favarite Model
class Favarite(models.Model):
    user=models.ForeignKey(User,on_delete=models.CASCADE)
    name= models.ForeignKey(Product,on_delete=models.CASCADE,related_name="favarite")
    is_favarit=models.BooleanField(default=False)
# cart models
class Cart(models.Model):
    user=models.ForeignKey(User,on_delete=models.CASCADE)
    def __str__(self):
        return self.user.username

# cart_item models
class Cart_Item(models.Model):
    cart=models.ForeignKey(Cart,on_delete=models.CASCADE)
    product_name=models.ForeignKey(Product,on_delete=models.CASCADE)
    quantity = models.PositiveIntegerField(default=1)
    price = models.DecimalField(max_digits=10, decimal_places=2)
    is_checked = models.BooleanField(default=False)
    create_at=models.DateTimeField(auto_now_add=True)

    def __str__(self):
        return f"Cart Item: {self.product_name.name} in Cart {self.cart.id}"
    # অথবা
    # def __str__(self):
    #   return str(self.cart)  # যদি Cart এর __str__() সঠিকভাবে সংজ্ঞায়িত থাকে

class Order(models.Model):
    user = models.ForeignKey(User, on_delete=models.CASCADE)
    order_number = models.CharField(max_length=100, unique=True,blank=True)
    total_amount = models.DecimalField(max_digits=10, decimal_places=2, default=0.00)
    delivery = models.CharField(max_length=20, choices=[('Office', 'office'), ('Home', 'home')], default='Pending')
    created_at = models.DateTimeField(auto_now_add=True)

    def save(self, *args, **kwargs):
        if not self.order_number:
            today = timezone.now().strftime('%Y%m%d')
            count = Order.objects.filter(order_number__startswith=f"{today}").count() + 1
            self.order_number = f"{today}-{count:06d}"
        super().save(*args, **kwargs)

    def __str__(self):
        return self.order_number


class OrderAddress(models.Model):
    order = models.OneToOneField(Order, on_delete=models.CASCADE, related_name='address')
    name = models.CharField(max_length=100)
    phone = models.CharField(max_length=20)
    street = models.CharField(max_length=255)
    city = models.CharField(max_length=100)
    zip_code = models.CharField(max_length=10)
    country = models.CharField(max_length=100)

    def __str__(self):
        return f"{self.name} - {self.city}"


class OrderItem(models.Model):
    order = models.ForeignKey(Order, on_delete=models.CASCADE, related_name='items')
    product_name = models.ForeignKey(Product, on_delete=models.CASCADE, related_name='product')
    quantity = models.PositiveIntegerField()
    price = models.DecimalField(max_digits=10, decimal_places=2)

    def __str__(self):
        return f"{self.quantity} x {self.product_name}"


# class Payment(models.Model):
#     order = models.OneToOneField(Order, on_delete=models.CASCADE, related_name='payment')
#     payment_method = models.CharField(max_length=50)
#     payment_id = models.CharField(max_length=100)
#     amount_paid = models.DecimalField(max_digits=10, decimal_places=2)
#     payment_status = models.CharField(max_length=20, choices=[('Pending', 'Pending'), ('Completed', 'Completed')])
#     paid_at = models.DateTimeField(auto_now_add=True)

#     def __str__(self):
#         return f"Payment {self.payment_id} for Order {self.order.order_number}"
