from rest_framework import serializers
from .models import *
from django.contrib.auth.models import User
# profile model
class SliderSerializer(serializers.ModelSerializer):
    class Meta:
        model = Slider
        fields = '__all__'
# user serializer
class UserSerializer(serializers.ModelSerializer):
    class Meta:
        model = User
        fields= ['id','username','first_name','last_name','password','email']
        extra_kwargs={
            'password':{'write_only':True}
        }
    def create(self, validated_data):
        user = User(
            username=validated_data['username'],
            # first_name=validated_data['first_name'],
            # last_name=validated_data['last_name']
        )
        user.set_password(validated_data['password'])
        user.save()
        return user
# profile serializer
class UserProfileSerializer(serializers.ModelSerializer):
    user = UserSerializer(read_only=True)
    class Meta:
        model = UserProfile
        fields = '__all__'
# catagory serializer
class CatagorySerializer(serializers.ModelSerializer):
    class Meta:
        model = Catagory
        fields='__all__'
# product image serializer
class ProductImageSerializer(serializers.ModelSerializer):
    class Meta:
        model = Product_Image
        fields='__all__'
# favarite serializer
class FavariteSerializer(serializers.ModelSerializer):
    class Meta:
        model = Favarite
        fields='__all__'
        # depth=1
# product serializer
class ProductSerializer(serializers.ModelSerializer):
    images = ProductImageSerializer(many=True, read_only=True)
    # favarite=FavariteSerializer(read_only=True,many =True)
    class Meta:
        model = Product
        fields = '__all__'
        # depth= 1

# cart serializer   
class CartSerializer(serializers.ModelSerializer):
    class Meta:
        model = Cart
        fields='__all__'
# cart item serializer
class Cart_ItemSerializer(serializers.ModelSerializer):
    # product_name = ProductSerializer(read_only=True)
    class Meta:
        model = Cart_Item
        fields='__all__'
        # depth = 1

# order serializer
class OrderAddressSerializer(serializers.ModelSerializer):
    class Meta:
        model = OrderAddress
        fields='__all__'

# order item serializer
class OrderItemSerializer(serializers.ModelSerializer):
    class Meta:
        model = OrderItem
        fields='__all__'
# class PaymentSerializer(serializers.ModelSerializer):
#     class Meta:
#         model = Payment
#         fields='__all__'
class OrderSerializer(serializers.ModelSerializer):
    class Meta:
        model = Order
        fields='__all__'

