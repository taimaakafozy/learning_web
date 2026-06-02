import 'dart:convert';
import 'dart:typed_data';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:untitled34/project/show_profile.dart';
import 'package:video_player/video_player.dart'; // استيراد حزمة مشغل الفيديو
import 'package:untitled34/project/home.dart';

// الكلاس الرئيسي للواجهة
class VideoList extends StatefulWidget {
  final int subjectId;

  VideoList({required this.subjectId});

  @override
  _VideoListState createState() => _VideoListState();
}

// كلاس للمتغيرات المستخدمة
class _VideoListState extends State<VideoList> {
  List<Video> _videos = [];
  bool _isLoading = false;
  String _message = '';
  Uint8List? _selectedFileBytes;
  String? _selectedFileName;
  double? _selectedFileSize; // لإضافة حجم الملف
  @override
  void initState() {
    super.initState();
    _fetchVideos();
  }

  Future<void> _saveToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('access_token', token);
  }

  Future<String?> _getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('access_token');
  }

  Future<void> _fetchVideos() async {
    setState(() {
      _isLoading = true;
    });

    final token = await _getToken();

    // تأكد من استرجاع الرمز بشكل صحيح
    if (token == null || token.isEmpty) {
      setState(() {
        _isLoading = false;
        _message = 'Error: Access token is null or empty';
      });
      print('Error: Access token is null or empty');
      return;
    }

    print('Access token: $token'); // نقطة تصحيح

    final url = Uri.parse(
        'http://127.0.0.1:8000/api/getVideos/admin/${widget.subjectId}');

    try {
      final response = await http.get(
        url,
        headers: {
          'Authorization': 'Bearer $token',
          'Accept': 'application/json', // تأكد من إضافة مفتاح Accept
        },
      );

      if (response.statusCode == 200) {
        final jsonResponse = json.decode(response.body);
        if (jsonResponse['status'] == true) {
          setState(() {
            _videos = (jsonResponse['data'] as List)
                .map((videoJson) => Video.fromJson(videoJson))
                .toList();
            _message = "لا يوجد فيديوهات لعرضها ";
          });
        } else {
          setState(() {
            _message = 'Failed to retrieve videos.';
          });
        }
      } else {
        setState(() {
          _message = 'لا يوجد فيديوهات';
        });
      }
    } catch (e) {
      setState(() {
        _message = 'Error fetching videos: $e';
      });
      print('Error fetching videos: $e'); // نقطة تصحيح
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  Future<void> _deleteVideo(int id) async {
    setState(() {
      _isLoading = true;
    });

    final token = await _getToken();

    if (token == null || token.isEmpty) {
      setState(() {
        _isLoading = false;
        _message = 'Error: Access token is null or empty';
      });
      print('Error: Access token is null or empty');
      return;
    }

    final url = Uri.parse('http://127.0.0.1:8000/api/deleteVideo/$id');

    try {
      final response = await http.delete(
        url,
        headers: {
          'Authorization': 'Bearer $token',
          'Accept': 'application/json', // تأكد من إضافة مفتاح Accept
        },
      );

      if (response.statusCode == 200) {
        final jsonResponse = json.decode(response.body);
        if (jsonResponse['status'] == true) {
          setState(() {
            _videos.removeWhere((video) => video.id == id);
            _message = jsonResponse['message'];
          });
        } else {
          setState(() {
            _message = 'Failed to delete video.';
          });
        }
      } else {
        setState(() {
          _message =
              'Failed to delete video. Status code: ${response.statusCode}';
        });
      }
    } catch (e) {
      setState(() {
        _message = 'Error deleting video: $e';
      });
      print('Error deleting video: $e'); // نقطة تصحيح
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  Future<void> _updateVideo(int id, String videoName) async {
    setState(() {
      _isLoading = true;
    });

    final token = await _getToken();

    if (token == null || token.isEmpty) {
      setState(() {
        _isLoading = false;
        _message = 'Error: Access token is null or empty';
      });
      print('Error: Access token is null or empty');
      return;
    }

    final url = Uri.parse('http://127.0.0.1:8000/api/updateVideo/$id');

    try {
      final request = http.MultipartRequest('POST', url)
        ..headers['Authorization'] = 'Bearer $token'
        ..headers['Accept'] = 'application/json'
        ..fields['video_name'] = videoName;

      // التحقق من وجود ملف مختار وإضافته إلى الطلب
      if (_selectedFileBytes != null && _selectedFileName != null) {
        request.files.add(http.MultipartFile.fromBytes(
            'video_file', _selectedFileBytes!,
            filename: _selectedFileName));
      }

      final response = await request.send();

      final responseBody = await response.stream.bytesToString();

      if (response.statusCode == 200) {
        final jsonResponse = json.decode(responseBody);
        if (jsonResponse['status'] == true) {
          setState(() {
            _message = jsonResponse['message'];
            // تحديث الفيديو في القائمة إذا لزم الأمر
            final video = _videos.firstWhere((video) => video.id == id);
            video.name = videoName;
          });
        } else {
          setState(() {
            _message = 'Failed to update video.';
          });
        }
      } else {
        setState(() {
          _message =
              'Failed to update video. Status code: ${response.statusCode}';
        });
      }
    } catch (e) {
      setState(() {
        _message = 'Error updating video: $e';
      });
      print('Error updating video: $e');
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  Future<void> _showUpdateDialog(BuildContext context, Video video) async {
    final TextEditingController nameController =
        TextEditingController(text: video.name);

    final newVideoName = await showDialog<String>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('تحديث الفيديو'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              TextField(
                controller: nameController,
                decoration: InputDecoration(labelText: 'اسم الفيديو'),
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: () async {
                  await _pickFile(); // استدعاء دالة اختيار الملف
                  Navigator.of(context).pop(nameController.text);
                },
                child: Text(_selectedFileName != null
                    ? 'تم اختيار الملف: $_selectedFileName'
                    : 'اختر ملف الفيديو'),
              ),
            ],
          ),
          actions: <Widget>[
            TextButton(
              child: Text('إلغاء'),
              onPressed: () {
                Navigator.of(context).pop(null);
              },
            ),
            TextButton(
              child: Text('تحديث'),
              onPressed: () {
                Navigator.of(context).pop(nameController.text);
              },
            ),
          ],
        );
      },
    );

    if (newVideoName != null && _selectedFileBytes != null) {
      _updateVideo(video.id, newVideoName);
    } else {
      print('لم يتم اختيار ملف جديد أو اسم الفيديو فارغ');
    }
  }

  Future<void> _pickFile() async {
    try {
      final result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['mp4', 'avi', 'mov'],
      );
      if (result != null &&
          result.files.isNotEmpty &&
          result.files.single.bytes != null) {
        setState(() {
          _selectedFileBytes = result.files.single.bytes;
          _selectedFileName = result.files.single.name;
          _selectedFileSize = result.files.single.size /
              (1024 * 1024); // تحويل الحجم إلى ميغابايت
          print(
              'File selected: $_selectedFileName, Size: $_selectedFileSize MB'); // Debug print
        });
      } else {
        print('No file selected or bytes are null'); // Debug print
      }
    } catch (e) {
      print('Error picking file: $e'); // Debug print
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDesktop = MediaQuery.of(context).size.width >= 829;
    final isDesk = MediaQuery.of(context).size.width >= 1470;
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.white,
          title: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              isDesk
                  ? Row(
                      children: [
                        IconButton(
                          icon: const Icon(
                            Icons.person,
                            color: Colors.blueGrey,
                          ),
                          onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) {
                              return ProfileScreen();
                            }),
                          );
                        },
                        ),
                        SizedBox(
                          width: 600,
                        ),
                      ],
                    )
                  : Container(),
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
            : _videos.isNotEmpty
                ? Center(
                    child: Stack(
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            image: DecorationImage(
                                image: AssetImage('images/image5.png'),
                                fit: BoxFit.cover),
                          ),
                        ),
                        Container(
                          child: ListView.builder(
                            padding: EdgeInsets.all(20),
                            itemCount: _videos.length,
                            itemBuilder: (context, index) {
                              final video = _videos[index];
                              return Container(
                                child: Card(
                                  margin: EdgeInsets.symmetric(
                                      vertical: 8, horizontal: 16),
                                  elevation: 4,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.all(16.0),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        ListTile(
                                          contentPadding: EdgeInsets.zero,
                                          leading: Icon(Icons.video_library,
                                              color: Colors.blue, size: 40),
                                          title: Text(
                                            video.name,
                                            style: TextStyle(
                                              fontSize: 18,
                                              fontWeight: FontWeight.bold,
                                              color: Colors.blueGrey,
                                            ),
                                          ),
                                          subtitle: Text(
                                            video.url,
                                            style: TextStyle(
                                              fontSize: 14,
                                              color: Colors.blueGrey[300],
                                            ),
                                          ),
                                          trailing: IconButton(
                                              icon: Icon(Icons.play_arrow,
                                                  color: Colors.green,
                                                  size: 30),
                                              onPressed: () {
                                                Navigator.push(
                                                  context,
                                                  MaterialPageRoute(
                                                    builder: (context) =>
                                                        VideoPlayerScreen(
                                                            videoUrl: video
                                                                .url), // استخدم الـ url
                                                  ),
                                                );
                                              }),
                                        ),
                                        SizedBox(height: 8),
                                        Divider(),
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceAround,
                                          children: [
                                            MaterialButton(
                                              onPressed: () {
                                                _deleteVideo(video.id);
                                              },
                                              child: Container(
                                                  decoration: BoxDecoration(),
                                                  width: 170,
                                                  height: 40,
                                                  child: Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .center,
                                                    children: [
                                                      Text(
                                                        "    حذف ",
                                                        style: TextStyle(
                                                            color: Colors.black,
                                                            fontSize: 16),
                                                      ),
                                                      SizedBox(
                                                        width: 4,
                                                      ),
                                                      Icon(
                                                        Icons.delete,
                                                        color: Colors.red,
                                                        size: 15,
                                                      ),
                                                    ],
                                                  )),
                                            ),
                                            MaterialButton(
                                              onPressed: () {
                                                // عرض Dialog لطلب اسم الفيديو الجديد
                                                showDialog(
                                                  context: context,
                                                  builder:
                                                      (BuildContext context) {
                                                    String newName = '';
                                                    return AlertDialog(
                                                      title: Text(
                                                          'تعديل اسم الفيديو'),
                                                      content: TextField(
                                                        onChanged: (value) {
                                                          newName = value;
                                                        },
                                                        decoration: InputDecoration(
                                                            hintText:
                                                                "أدخل اسم الفيديو الجديد"),
                                                      ),
                                                      actions: <Widget>[
                                                        TextButton(
                                                          child: Text("إلغاء"),
                                                          onPressed: () {
                                                            Navigator.of(
                                                                    context)
                                                                .pop();
                                                          },
                                                        ),
                                                        TextButton(
                                                          child: Text("حفظ"),
                                                          onPressed: () {
                                                            if (newName
                                                                .isNotEmpty) {
                                                              setState(() {
                                                                // تحديث اسم الفيديو في القائمة
                                                                _videos =
                                                                    _videos.map(
                                                                        (v) {
                                                                  if (v.id ==
                                                                      video
                                                                          .id) {
                                                                    return Video(
                                                                      id: v.id,
                                                                      subjectId:
                                                                          v.subjectId,
                                                                      name:
                                                                          newName, // تحديث الاسم هنا
                                                                      url:
                                                                          v.url,
                                                                    );
                                                                  }
                                                                  return v;
                                                                }).toList();
                                                              });

                                                              // استدعاء الـ API لتحديث الفيديو في السيرفر
                                                              _updateVideo(
                                                                  video.id,
                                                                  newName);

                                                              Navigator.of(
                                                                      context)
                                                                  .pop(); // إغلاق الـ Dialog
                                                            }
                                                          },
                                                        ),
                                                      ],
                                                    );
                                                  },
                                                );
                                              },
                                              child: Container(
                                                decoration: BoxDecoration(),
                                                width: 170,
                                                height: 40,
                                                child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.center,
                                                  children: [
                                                    Text(
                                                      "   تعديل المعلومات ",
                                                      style: TextStyle(
                                                          color: Colors.black,
                                                          fontSize: 16),
                                                    ),
                                                    SizedBox(width: 4),
                                                    Icon(Icons.edit,
                                                        color: Colors.blue,
                                                        size: 15),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  )
                : Center(child: Text(_message)),
      ),
    );
  }
}

// شاشة مشغل الفيديو
class VideoPlayerScreen extends StatefulWidget {
  final String videoUrl;

  VideoPlayerScreen({required this.videoUrl});

  @override
  _VideoPlayerScreenState createState() => _VideoPlayerScreenState();
}

class _VideoPlayerScreenState extends State<VideoPlayerScreen> {
  late VideoPlayerController _controller;
  bool _isPlaying = false;

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.network(widget.videoUrl)
      ..initialize().then((_) {
        setState(() {}); // تحديث حالة الشاشة بعد التهيئة
        _controller.play(); // تشغيل الفيديو تلقائيًا
        _isPlaying = true;
      });
  }

  @override
  void dispose() {
    _controller.dispose(); // تحرير الموارد عند التخلص من الشاشة
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // final isDesktop = MediaQuery.of(context).size.width >= 829;
    // final isDesk = MediaQuery.of(context).size.width >= 1470;
    return Scaffold(
      body: Center(
        child: _controller.value.isInitialized
            ? AspectRatio(
                aspectRatio: _controller.value.aspectRatio,
                child: VideoPlayer(_controller),
              )
            : CircularProgressIndicator(),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          setState(() {
            if (_isPlaying) {
              _controller.pause();
            } else {
              _controller.play();
            }
            _isPlaying = !_isPlaying;
          });
        },
        child: Icon(
          _isPlaying ? Icons.pause : Icons.play_arrow,
        ),
      ),
    );
  }
}

// نموذج بيانات الفيديو
class Video {
  final int id;
  final int subjectId;
  String name;
  final String url;

  Video({
    required this.id,
    required this.subjectId,
    required this.name,
    required this.url,
  });

  factory Video.fromJson(Map<String, dynamic> json) {
    return Video(
      id: json['id'],
      subjectId: int.parse(json['subject_id']),
      name: json['name'],
      url: json['url'],
    );
  }
}
