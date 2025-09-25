from django.shortcuts import render
from .models import *
from .serializer import *
from django.contrib.auth.models import User
from rest_framework.views import APIView
from rest_framework.response import Response
from rest_framework import status
from rest_framework.authentication import SessionAuthentication, TokenAuthentication
from rest_framework.permissions import IsAuthenticated
from rest_framework.authtoken.models import Token
# Slider view
class SliderView(APIView):
    def get(self, request):
        slider = Slider.objects.all()
        serializer = SliderSerializer(slider, many=True)
        return Response(serializer.data)
#login view
class LoginView(APIView):
    def post(self, request):
        username = request.data.get('username')
        password = request.data.get('password')
        user = User.objects.filter(username=username).first()
        if user and user.check_password(password):
            token, created = Token.objects.get_or_create(user=user)
            return Response({'token': token.key}, status=status.HTTP_200_OK)
        return Response({'error': 'Invalid credentials'}, status=status.HTTP_400_BAD_REQUEST)
# registration view
class RegisterView(APIView):
    def post(self,request):
        data=request.data
        user = User.objects.filter(username=data["username"]).first()
        serializer = UserSerializer(data=data)
        if not user:
            if serializer.is_valid():
                user=serializer.save()
                token=Token.objects.create(user=user)
                UserProfile.objects.create(user=user)
                    # create a cart for the new user
                Cart.objects.create(user=user)
                return Response({'token': token.key}, status=status.HTTP_201_CREATED)
            return Response(serializer.errors, status=status.HTTP_400_BAD_REQUEST)
        return Response({'You have alrady an account this name'}, status=status.HTTP_400_BAD_REQUEST)
    
# user profile view
class UserProfileView(APIView):
    authentication_classes = [SessionAuthentication, TokenAuthentication]
    permission_classes = [IsAuthenticated]
    def get(self,request):
        user=User.objects.get(id=request.user.id)
        profilePic=UserProfile.objects.get(user=request.user)
        profilePicSer=UserProfileSerializer(profilePic)
        profile_picture=profilePicSer.data['profile_picture']
        serializer =UserSerializer(user)
        profile=serializer.data
        profile['image']=profile_picture
        return Response (profile)
    def put(self, request):
        try:
            profile = UserProfile.objects.get(user=request.user)
        except UserProfile.DoesNotExist:
            return Response({"error": "Profile not found"}, status=status.HTTP_404_NOT_FOUND)

        profile_serializer = UserProfileSerializer(profile, data=request.data, partial=True)

        if profile_serializer.is_valid():
            profile_serializer.save()
            return Response(profile_serializer.data, status=status.HTTP_200_OK)

        return Response(profile_serializer.errors, status=status.HTTP_400_BAD_REQUEST)


        
# catagory view
class CatagoryView(APIView):
    def get(self,request):
        catagory=Catagory.objects.all()
        serializer =CatagorySerializer(catagory,many=True)
        return Response (serializer.data)
    def post(self,request):
        serializer = CatagorySerializer(data=request.data)
        if serializer.is_valid():
            serializer.save()
            return Response(serializer.data, status=status.HTTP_201_CREATED)
        return Response(serializer.errors, status=status.HTTP_400_BAD_REQUEST)
# Product view
class ProductView(APIView):
    authentication_classes = [SessionAuthentication, TokenAuthentication]
    permission_classes = [IsAuthenticated]

    def get(self, request):
        catagory_id = int(request.query_params.get('catagory', 0))
        data = []
        if catagory_id !=0:
            products = Product.objects.filter(catagory_id=catagory_id)
            serializer = ProductSerializer(products, many=True)
            for item in serializer.data:
                try:
                    favorite = Favarite.objects.get(user=request.user, name_id=item['id'])
                    item['is_favarit'] = favorite.is_favarit
                except Favarite.DoesNotExist:
                    item['is_favarit'] = False
                data.append(item)
        else:
            products = Product.objects.all()
            serializer = ProductSerializer(products, many=True)
            for item in serializer.data:
                try:
                    favorite = Favarite.objects.get(user=request.user, name_id=item['id'])
                    item['is_favarit'] = favorite.is_favarit
                except Favarite.DoesNotExist:
                    item['is_favarit'] = False
                data.append(item)
        return Response(data)
   # product search view
    def post(self,request):
        data=request.data["name"]
        product=Product.objects.all()
        serializer = ProductSerializer(product,many=True)
        itenproduct=[]
        for item in serializer.data:
            if data != "":
                if data in item['name']:
                    try:
                        favorite = Favarite.objects.get(user=request.user, name_id=item['id'])
                        item['is_favarit'] = favorite.is_favarit
                    except Favarite.DoesNotExist:
                        item['is_favarit'] = False
                    itenproduct.append(item)
        return Response (itenproduct)
# Favarite view
class FavoriteView(APIView):
    authentication_classes = [SessionAuthentication, TokenAuthentication]
    permission_classes = [IsAuthenticated]
    def get(self,request):
        product=Favarite.objects.filter(user=request.user,is_favarit=True)
        favarit_product=[]
        serializer =FavariteSerializer(product,many=True)
        for item in serializer.data:
            f_product=Product.objects.filter(id=item['name']).first()
            f_serializer=ProductSerializer(f_product)
            f_data=f_serializer.data
            f_data["is_favarit"]=item["is_favarit"]
            favarit_product.append(f_data)
        
        return Response (favarit_product,status=status.HTTP_200_OK)
    def post(self, request):
        try:
            data = request.data["id"]
            product=Product.objects.get(id=data)
            # ফেভারিট আছে কিনা চেক করছি
            favorite = Favarite.objects.filter(user=request.user, name=product).first()
            if favorite:
                # ফেভারিট আগে থেকেই আছে
                fvp=favorite.is_favarit
                favorite.is_favarit=not fvp
                favorite.save()
                return Response({"is_favarit": favorite.is_favarit}, status=status.HTTP_200_OK)
            else:
                # নতুন ফেভারিট তৈরি করছি
                new_favorite = Favarite.objects.create(user=request.user, name=product, is_favarit=True)
                return Response({"message": "Product added to favorites"}, status=status.HTTP_201_CREATED)
                
        except Product.DoesNotExist:
            return Response({"error": "Product not found"}, status=status.HTTP_404_NOT_FOUND)
        except KeyError:
            return Response({"error": "ID field is required"}, status=status.HTTP_400_BAD_REQUEST)
        except Exception as e:
            return Response({"error": str(e)}, status=status.HTTP_500_INTERNAL_SERVER_ERROR)
# Cart Item view
class CartItemView(APIView):
    authentication_classes = [SessionAuthentication, TokenAuthentication]
    permission_classes = [IsAuthenticated]
    def get(self,request):
        cart=Cart.objects.get(user=request.user)
        all_user= Cart_Item.objects.filter(cart=cart)
        serializer=Cart_ItemSerializer(all_user,many=True)
        data= []
        # productImg= ProductImageSerializer(Product_Image.objects.all(), many=True)
        for item in serializer.data:
            product=item['product_name']
            try:
                product_image = Product_Image.objects.filter(name=product).first()

                item['image'] = product_image.image.url if product_image else None
                item['product_id'] = product
                item['product_name'] = Product.objects.get(id=product).name
            except Product_Image.DoesNotExist:
                item['image'] = None
            data.append(item)
        return Response(data)
    # cart item add or remove
    def post(self, request):
        product_id = request.data.get('id')
        action = request.data.get('action', 'add')  # default = 'add'

        if not product_id:
            return Response({'error': 'Product ID not provided'}, status=status.HTTP_400_BAD_REQUEST)

        cart = Cart.objects.filter(user=request.user).first()
        if not cart:
            return Response({'error': 'Cart not found'}, status=status.HTTP_404_NOT_FOUND)

        product = Product.objects.filter(id=product_id).first()
        if not product:
            return Response({'error': 'Invalid product ID'}, status=status.HTTP_404_NOT_FOUND)

        cart_item = Cart_Item.objects.filter(cart=cart, product_name=product).first()

        if cart_item:
            if action == 'add':
                cart_item.quantity += 1
                cart_item.save()
            elif action == 'remove':
                cart_item.quantity -= 1
                if cart_item.quantity <= 0:
                    cart_item.delete()
                    return Response({'message': 'Item removed from cart'}, status=status.HTTP_200_OK)
                cart_item.save()
            serializer = Cart_ItemSerializer(cart_item)
        else:
            if action == 'add':
                serializer = Cart_ItemSerializer(data={'cart': cart.id, 'product_name': product.id,'price':product.selling_price, 'quantity': 1})
                if serializer.is_valid():
                    serializer.save()
                else:
                    return Response(serializer.errors, status=status.HTTP_400_BAD_REQUEST)
            else:
                return Response({'error': 'Item not in cart'}, status=status.HTTP_404_NOT_FOUND)

        return Response(serializer.data, status=status.HTTP_200_OK)
class OrderView(APIView):
    authentication_classes = [SessionAuthentication, TokenAuthentication]
    permission_classes = [IsAuthenticated]
    # order details get kora
    def get(self,request):
        order=Order.objects.filter(user=request.user)
        ordata=[]
        for i in order:
            try:
                item=OrderItem.objects.filter(order=i)
                address=OrderAddress.objects.get(order=i)
            except OrderItem.DoesNotExist and OrderAddress.DoesNotExist:
                 return Response({'error': 'Item not pounds'}, status=status.HTTP_404_NOT_FOUND)
               
            serializers=OrderSerializer(i)
            itemsserializers = OrderItemSerializer(item,many=True)
            addressserializers = OrderAddressSerializer(address)
            ordata.append({
                "ordar":serializers.data,
                "item":itemsserializers.data,
                "address":addressserializers.data,
            })
        return Response (ordata,status=status.HTTP_200_OK)
# order toire kora
    def post(self, request, format=None):
        data = request.data
        user= request.user
        order_items_id = data['products']
       
        cart=Cart.objects.get(user=user)
        cart_item=Cart_Item.objects.filter(cart=cart)
        # প্রথমে order serializer
        serializers = OrderSerializer(data={'user': user.id, 'total_amount': data['total_amount'], 'delivery': data['delivery']})

        if not serializers.is_valid():
            return Response(serializers.errors, status=status.HTTP_400_BAD_REQUEST)

        serializers.save()
        orderid = serializers.data['id']
       
        # এখন items এর serializer
        items = []
        
        # প্রতিটি item এ order id যুক্ত করুন
        for id in order_items_id:
            cart_item = Cart_Item.objects.filter(id=id).first()
            if cart_item:
                items.append({
                    'order': orderid,
                    'product_name': cart_item.product_name.id,
                    'quantity': cart_item.quantity,
                    'price': cart_item.price,
                })
                Cart_Item.objects.filter(id=id).delete()  # Uncomment if you want to remove items from cart after order

            else:
                return Response({'error': f'Item with id {id} not found in cart'}, status=status.HTTP_404_NOT_FOUND)
      
        addressdata={'name': data['name'], 'phone': data['phone'], 'street': data['street'], 'city': data['city'], 'zip_code': data['zip_code'], 'country': data['country']}
        addressdata['order'] = orderid
        itemsserializers = OrderItemSerializer(data=items, many=True)
        addressserializers = OrderAddressSerializer(data=addressdata)
        if not items:
            Order.objects.get(id=orderid).delete()
            return Response(status=status.HTTP_400_BAD_REQUEST)
        elif itemsserializers.is_valid() and addressserializers.is_valid():
            itemsserializers.save()
            addressserializers.save()
            # Cart_Item.objects.filter(cart=cart,).delete()
            return Response({
                "order": serializers.data,
                "items": itemsserializers.data,
                "address":addressserializers.data,
                }, status=status.HTTP_201_CREATED)
        else:
            errors = {
            "items_errors": itemsserializers.errors,
            "address_errors": addressserializers.errors,
            }
            Order.objects.get(id=orderid).delete()
            return Response(errors, status=status.HTTP_400_BAD_REQUEST)
