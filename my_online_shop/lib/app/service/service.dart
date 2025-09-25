import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:my_online_shop/app/data/models/product_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Service {
  static String baseUrl = "http://192.168.0.145:8000";
  // static String baseUrl = "http://127.0.0.1:8000";
  //.......login api coll.........
  static Future<String> login(String username, String password) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final response = await http.post(
      Uri.parse("$baseUrl/api/login/"),
      body: {"username": username, "password": password},
    );
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      prefs.setString('token', data["token"]);
      return response.body;
    } else {
      throw Exception('Failed to login');
    }
  }

  //............register api coll ............
  static Future<String> register(
    String username,
    String email,
    String password,
  ) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final response = await http.post(
      Uri.parse("$baseUrl/api/register/"),
      body: {"username": username, "email": email, "password": password},
    );
    if (response.statusCode == 201) {
      final data = jsonDecode(response.body);
      prefs.setString('token', data["token"]);
      print(response.body);
      return response.body;
    } else {
      throw Exception(jsonDecode(response.body));
    }
  }

  // .........Catagory api coll............
  static Future<List> catagory() async {
    final response = await http.get(Uri.parse("$baseUrl/api/catagory/"));
    if (response.statusCode == 200) {
      // print(response.body);
      List data = jsonDecode(response.body);

      return data;
    } else {
      throw Exception('Failed to load categories');
    }
  }

  // ............product.........
  static Future<List<ProductModel>> product(int catagoryId) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final response = await http.get(
      headers: {
        'Authorization': 'Token ${prefs.getString('token') ?? ''}',
        'Content-Type': 'application/json',
      },
      Uri.parse("$baseUrl/api/product/?catagory=$catagoryId"),
    );
    if (response.statusCode == 200) {
      List<dynamic> jsonList = jsonDecode(response.body);
      List<ProductModel> data =
          jsonList.map((item) => ProductModel.fromJson(item)).toList();
      return data;
    } else {
      throw Exception('Failed to load product');
    }
  }

  // all favarite product
  static Future<List<ProductModel>> favaritProduct() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final response = await http.get(
      headers: {
        'Authorization': 'Token ${prefs.getString('token') ?? ''}',
        'Content-Type': 'application/json',
      },
      Uri.parse("$baseUrl/api/favarite/"),
    );
    if (response.statusCode == 200) {
      List<dynamic> jsonList = jsonDecode(response.body);
      List<ProductModel> data =
          jsonList.map((item) => ProductModel.fromJson(item)).toList();
      return data;
    } else {
      throw Exception('Failed to load favarite product');
    }
  }

  // product favarite and unfavarite...
  static Future favarite(int id) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final response = await http.post(
      headers: {
        'Content-Type': "application/json",
        "Authorization": 'Token ${prefs.getString('token') ?? ''}',
      },
      body: jsonEncode({'id': id}),
      Uri.parse("$baseUrl/api/favarite/"),
    );
    if (response.statusCode == 200) {
      print(jsonDecode(response.body));
    } else {
      throw Exception('Failed to add favorite');
    }
  }

  // Cart list API call
  static Future<List> cartList() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final response = await http.get(
      headers: {
        'Content-Type': "application/json",
        "Authorization": 'Token ${prefs.getString('token')}',
      },
      Uri.parse("$baseUrl/api/cartitem/"),
    );
    if (response.statusCode == 200) {
      List data = jsonDecode(response.body);
      return data;
    } else {
      throw Exception('Failed to load cart list');
    }
  }

  // Add to cart API call
  static addCart(int id) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final response = await http.post(
      headers: {
        'Content-Type': "application/json",
        "Authorization": 'Token ${prefs.getString('token') ?? ''}',
      },
      body: jsonEncode({'id': id, 'action': 'add'}),
      Uri.parse("$baseUrl/api/cartitem/"),
    );
    if (response.statusCode == 200) {
    } else {
      throw Exception('Failed to add to cart');
    }
  }

  // Remove from cart API call
  static removeCart(int id) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final response = await http.post(
      headers: {
        'Content-Type': "application/json",
        "Authorization": 'Token ${prefs.getString('token')}',
      },
      body: jsonEncode({'id': id, 'action': 'remove'}),
      Uri.parse("$baseUrl/api/cartitem/"),
    );

    if (response.statusCode == 200) {
    } else {
      throw Exception('Failed to remove from cart');
    }
  }

  // bunner API call
  static Future bunner() async {
    final response = await http.get(Uri.parse("$baseUrl/api/slider/"));
    if (response.statusCode == 200) {
      List data = jsonDecode(response.body);
      return data;
    } else {
      throw Exception('Failed to load bunner');
    }
  }

  // order API call
  static Future order(
    List orderProductsId,
    double total_amount,
    String delivery,
    String name,
    String phone,
    String street,
    String city,
    String zip_code,
    String country,
  ) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final response = await http.post(
      headers: {
        'Content-Type': "application/json",
        'Authorization': 'Token ${prefs.getString('token') ?? ''}',
      },
      body: jsonEncode({
        'products': orderProductsId,
        'total_amount': total_amount,
        'delivery': delivery,
        'name': name,
        'phone': phone,
        'street': street,
        'city': city,
        'zip_code': zip_code,
        'country': country,
      }),
      Uri.parse("$baseUrl/api/order/"),
    );
    if (response.statusCode == 201) {
      final data = jsonDecode(response.body);
      return data;
    } else {
      throw Exception('Failed to place order');
    }
  }

  // User profile API call
  static Future userProfile() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final response = await http.get(
      headers: {
        'Content-Type': "application/json",
        "Authorization": 'Token ${prefs.getString('token') ?? ''}',
      },
      Uri.parse("$baseUrl/api/profile/"),
    );
    if (response.statusCode == 200) {
      Map<String, dynamic> data = jsonDecode(response.body);
      return data;
    } else {
      throw Exception('Failed to load user profile');
    }
  }

  static Future updateProfile(String imagePath) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();

    var request = http.MultipartRequest(
      "PUT",
      Uri.parse("$baseUrl/api/profile/"),
    );

    // Authorization header
    request.headers['Authorization'] =
        'Token ${prefs.getString('token') ?? ''}';

    // Attach image file
    request.files.add(
      await http.MultipartFile.fromPath(
        'profile_picture', // Django field name
        imagePath,
      ),
    );

    // Send request
    final response = await request.send();

    if (response.statusCode == 200) {
      print("Profile updated successfully");
    } else {
      final respStr = await response.stream.bytesToString();
      print("Error: $respStr");
      throw Exception('Failed to update profile');
    }
  }

  // search data face
  static Future<List<ProductModel>> searchData(String sData) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final response = await http.post(
      headers: {
        'Authorization': 'Token ${prefs.getString('token') ?? ''}',
        'Content-Type': 'application/json',
      },
      body: jsonEncode({"name": sData}),
      Uri.parse("$baseUrl/api/product/"),
    );
    if (response.statusCode == 200) {
      List<dynamic> jsonList = jsonDecode(response.body);
      List<ProductModel> data =
          jsonList.map((item) => ProductModel.fromJson(item)).toList();
      return data;
    } else {
      throw Exception('Failed to load product');
    }
  }
}
