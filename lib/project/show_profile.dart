import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:untitled34/project/home.dart';

class ProfileScreen extends StatefulWidget {
  @override
  _ProfileScreenState createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  Map<String, dynamic>? _profileData;
  bool _isLoading = false;
  String _message = '';
  // متغيرات لتخزين البيانات التي سيتم تعديلها
  String? _firstName;
  String? _lastName;
  String? _phoneNo;
  String? _email;
  String? _password;

  @override
  void initState() {
    super.initState();
    _fetchProfile();
  }

  Future<void> _fetchProfile() async {
    setState(() {
      _isLoading = true;
    });

    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('access_token') ?? '';
    final url = Uri.parse('http://127.0.0.1:8000/api/profile/admin');

    try {
      final response = await http.get(
        url,
        headers: {
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        final jsonResponse = json.decode(response.body);
        print('Response: $jsonResponse'); // Log the response
        if (jsonResponse['status'] == 1) {
          setState(() {
            _profileData = jsonResponse['data'];
            _message = jsonResponse['message'];
          });
        } else {
          setState(() {
            _message = 'Failed to retrieve profile data.';
          });
        }
      } else {
        setState(() {
          _message =
              'Failed to retrieve profile data. Status code: ${response.statusCode}';
        });
      }
    } catch (e) {
      setState(() {
        _message = 'Error fetching profile data: $e';
      });
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  Future<void> _updateProfile() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('access_token') ?? '';
    final url =
        Uri.parse('http://127.0.0.1:8000/api/updateAdminInformations/admin/1');

    try {
      final response = await http.put(
        url,
        headers: {
          'Authorization': 'Bearer $token',
          'Accept': 'application/json',
        },
        body: {
          'first_name': _firstName ?? '',
          'last_name': _lastName ?? '',
          'phone_no': _phoneNo ?? '',
          'email': _email ?? '',
          'password': _password ?? '',
        },
      );

      final jsonResponse = json.decode(response.body);

      if (response.statusCode == 200 && jsonResponse['status'] == true) {
        setState(() {
          _message = jsonResponse['message'];
        });
      } else {
        setState(() {
          _message = 'فشل في تحديث البيانات.';
        });
      }
    } catch (e) {
      setState(() {
        _message = 'خطأ في تحديث البيانات: $e';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDesktop = MediaQuery.of(context).size.width >= 829;
    // ignore: unused_local_variable
    final isDesk = MediaQuery.of(context).size.width >= 1470;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            isDesktop
                ? Row(
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 15, vertical: 10),
                        child: Container(
                          decoration: BoxDecoration(
                              color: Colors.white54,
                              borderRadius: BorderRadius.circular(12)),
                          height: 40,
                          child: Row(
                            children: [
                              IconButton(
                                icon: const Icon(
                                  Icons.notification_important,
                                  color: Colors.blueGrey,
                                ),
                                onPressed: () {},
                              ),
                            ],
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 50, vertical: 10),
                        child: Container(
                          decoration: BoxDecoration(
                              color: Colors.white54,
                              borderRadius: BorderRadius.circular(12)),
                          height: 40,
                          child: Row(
                            children: [
                              IconButton(
                                icon: const Icon(
                                  Icons.forward_to_inbox,
                                  color: Colors.blueGrey,
                                ),
                                onPressed: () {},
                              ),
                            ],
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 15, vertical: 10),
                        child: Container(
                          decoration: BoxDecoration(
                              color: Colors.white54,
                              borderRadius: BorderRadius.circular(12)),
                          height: 40,
                          child: Row(
                            children: [
                              IconButton(
                                icon: const Icon(
                                  Icons.home,
                                  color: Colors.blueGrey,
                                ),
                                onPressed: () {
                                  Navigator.of(context).pushAndRemoveUntil(
                                    MaterialPageRoute(
                                        builder: (context) => Login()),
                                    (Route<dynamic> route) => false,
                                  );
                                },
                              ),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(
                        width: 280,
                      ),
                    ],
                  )
                : Container(),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 7),
              child: Container(
                decoration: BoxDecoration(
                    color: Colors.black12,
                    borderRadius: BorderRadius.circular(12)),
                width: 230,
                height: 40,
                child: TextField(
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    hintText: "                                       بحث  ",
                    hoverColor: Colors.cyan,
                    suffixIcon: IconButton(
                      icon: const Icon(
                        Icons.search_rounded,
                        color: Colors.black12,
                      ),
                      onPressed: () {},
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
        automaticallyImplyLeading:
            false, // هذا يمنع ظهور أيقونة الرجوع التلقائية
      ),
      body: _isLoading
          ? Center(child: CircularProgressIndicator())
          : _profileData != null
              ? Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Center(
                    child: Stack(
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            image: DecorationImage(
                                image: AssetImage('images/image5.png'),
                                fit: BoxFit.cover),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  MaterialButton(
                                    onPressed: () {
                                      showDialog(
                                        context: context,
                                        builder: (BuildContext context) {
                                          return AlertDialog(
                                            title: Text('تعديل المعلومات'),
                                            content: SingleChildScrollView(
                                              child: Column(
                                                children: [
                                                  TextField(
                                                    onChanged: (value) =>
                                                        _firstName = value,
                                                    decoration: InputDecoration(
                                                      labelText: 'الاسم الأول',
                                                      hintText: _profileData![
                                                          'first_name'],
                                                    ),
                                                  ),
                                                  TextField(
                                                    onChanged: (value) =>
                                                        _lastName = value,
                                                    decoration: InputDecoration(
                                                      labelText: 'الاسم الأخير',
                                                      hintText: _profileData![
                                                          'last_name'],
                                                    ),
                                                  ),
                                                  TextField(
                                                    onChanged: (value) =>
                                                        _phoneNo = value,
                                                    decoration: InputDecoration(
                                                      labelText: 'رقم الهاتف',
                                                      hintText: _profileData![
                                                          'phone_no'],
                                                    ),
                                                  ),
                                                  TextField(
                                                    onChanged: (value) =>
                                                        _email = value,
                                                    decoration: InputDecoration(
                                                      labelText:
                                                          'البريد الإلكتروني',
                                                      hintText: _profileData![
                                                          'email'],
                                                    ),
                                                  ),
                                                  TextField(
                                                    onChanged: (value) =>
                                                        _password = value,
                                                    decoration: InputDecoration(
                                                      labelText: 'كلمة المرور',
                                                      hintText: '********',
                                                    ),
                                                    obscureText: true,
                                                  ),
                                                ],
                                              ),
                                            ),
                                            actions: <Widget>[
                                              TextButton(
                                                child: Text('إلغاء'),
                                                onPressed: () {
                                                  Navigator.of(context).pop();
                                                },
                                              ),
                                              TextButton(
                                                child: Text('حفظ'),
                                                onPressed: () {
                                                  _updateProfile(); // استدعاء دالة التحديث
                                                  Navigator.of(context).pop();
                                                },
                                              ),
                                            ],
                                          );
                                        },
                                      );
                                    },
                                    child: Container(
                                      width: 170,
                                      height: 40,
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Text("   تعديل المعلومات ",
                                              style: TextStyle(
                                                  color: Colors.black,
                                                  fontSize: 16)),
                                          SizedBox(width: 4),
                                          Icon(Icons.edit,
                                              color: Colors.blue, size: 15),
                                        ],
                                      ),
                                    ),
                                  ),
                                  Text(
                                    "     تفاصيل الملف الشخصي",
                                    style: TextStyle(
                                        fontSize: 20,
                                        fontWeight: FontWeight.w900),
                                  )
                                ],
                              ),
                              SizedBox(
                                height: 35,
                              ),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  Text(
                                    ' ${_profileData!['first_name']} ',
                                    style: TextStyle(
                                        color: Colors.black,
                                        fontWeight: FontWeight.w900,
                                        fontSize: 23),
                                  ),
                                  Text(
                                    ' ${_profileData!['last_name']} ',
                                    style: TextStyle(
                                        color: Colors.black,
                                        fontWeight: FontWeight.w900,
                                        fontSize: 23),
                                  ),
                                ],
                              ),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  Text(
                                    ' ${_profileData!['email']} ',
                                    style: TextStyle(
                                        color: Colors.black,
                                        fontWeight: FontWeight.w900,
                                        fontSize: 17),
                                  ),
                                  Text(
                                    " : الأيميل  ",
                                    style: TextStyle(fontSize: 20),
                                  ),
                                  Icon(
                                    Icons.email,
                                    color: Colors.blueGrey,
                                  ),
                                ],
                              ),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  Text(
                                    ' ${_profileData!['role']} ',
                                    style: TextStyle(
                                        color: Colors.black,
                                        fontWeight: FontWeight.w900,
                                        fontSize: 17),
                                  ),
                                  Text(
                                    " : الدور  ",
                                    style: TextStyle(fontSize: 20),
                                  ),
                                  Icon(
                                    Icons.accessibility_new_sharp,
                                    color: Colors.blueGrey,
                                  ),
                                ],
                              ),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  Text(
                                    ' ${_profileData!['phone_no']} ',
                                    style: TextStyle(
                                        color: Colors.black,
                                        fontWeight: FontWeight.w900,
                                        fontSize: 17),
                                  ),
                                  Text(
                                    " : رقم الهاتف  ",
                                    style: TextStyle(fontSize: 20),
                                  ),
                                  Icon(
                                    Icons.phone,
                                    color: Colors.blueGrey,
                                  ),
                                ],
                              ),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  Text(
                                    ' ${_profileData!['created_at']} ',
                                    style: TextStyle(
                                        color: Colors.black,
                                        fontWeight: FontWeight.w900,
                                        fontSize: 17),
                                  ),
                                  Text(
                                    " : تاريخ الانشاء  ",
                                    style: TextStyle(fontSize: 20),
                                  ),
                                  Icon(
                                    Icons.date_range_outlined,
                                    color: Colors.blueGrey,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                )
              : Center(child: Text(_message)),
    );
  }
}
