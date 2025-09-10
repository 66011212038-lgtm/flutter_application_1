import 'package:flutter/material.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('ลงทะเบียนใหม่')),
      body: SizedBox(
        width: MediaQuery.of(context).size.width,

        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(30, 5, 30, 0),
                child: Text("ชื่อ-สกุล", style: TextStyle(fontSize: 16)),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(30, 5, 30, 15),
                child: TextField(
                  // controller: phoneNoCtl,
                  keyboardType: TextInputType.name,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderSide: BorderSide(width: 1),
                    ),
                  ),
                ),
              ),

              Padding(
                padding: const EdgeInsets.fromLTRB(30, 5, 30, 0),
                child: Text("หมายเลขโทรศัพท์", style: TextStyle(fontSize: 16)),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(30, 5, 30, 15),
                child: TextField(
                  // controller: passwordCtl,
                  keyboardType: TextInputType.phone,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderSide: BorderSide(width: 1),
                    ),
                  ),
                ),
              ),

              Padding(
                padding: const EdgeInsets.fromLTRB(30, 5, 30, 0),
                child: Text("อีเมล์", style: TextStyle(fontSize: 16)),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(30, 5, 30, 15),
                child: TextField(
                  // controller: passwordCtl,
                  keyboardType: TextInputType.emailAddress,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderSide: BorderSide(width: 1),
                    ),
                  ),
                ),
              ),

              Padding(
                padding: const EdgeInsets.fromLTRB(30, 5, 30, 0),
                child: Text("รหัสผ่าน", style: TextStyle(fontSize: 16)),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(30, 5, 30, 15),
                child: TextField(
                  // controller: passwordCtl,
                  obscureText: true,
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(
                      borderSide: BorderSide(width: 1),
                    ),
                  ),
                ),
              ),

              Padding(
                padding: const EdgeInsets.fromLTRB(30, 5, 30, 0),
                child: Text("ยืนยันรหัสผ่าน", style: TextStyle(fontSize: 16)),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(30, 5, 30, 15),
                child: TextField(
                  // controller: passwordCtl,
                  obscureText: true,
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(
                      borderSide: BorderSide(width: 1),
                    ),
                  ),
                ),
              ),

              Padding(
                padding: const EdgeInsets.fromLTRB(30, 0, 30, 0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    FilledButton(
                      onPressed: () {},
                      child: const Text(
                        'สมัครสมาชิก',
                        style: TextStyle(fontSize: 18),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
