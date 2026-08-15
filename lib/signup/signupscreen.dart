import 'package:flutter/material.dart';
import 'package:lab_5/Nav/NavBar.dart';
import 'package:lab_5/signin/signinscreen.dart';
class signupscreen extends StatelessWidget {
  const signupscreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 40.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                "Create an account",
                style: TextStyle(fontSize: 31, fontWeight: FontWeight.w600),
              ),
              Text(
                "Let’s create your account.",
                style: TextStyle(
                  color: Color(0xff808080),
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                ),
              ),
              SizedBox(height: 20),

              Text(
                'Full Name',
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
              ),
              TextFormField(
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.white,
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Color(0xffE6E6E6)),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Color(0xff3669C9)),
                  ),

                  hintText: 'Enter your full name',
                ),
              ),

              SizedBox(height: 20),

              // input field user name
              Text(
                'User Name',
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
              ),
              TextFormField(
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.white,
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Color(0xffE6E6E6)),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Color(0xff3669C9)),
                  ),

                  hintText: 'Enter your email address',
                ),
              ),

              SizedBox(height: 20),

              //input field password
              Text(
                'Password',
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
              ),
              TextFormField(
                decoration: InputDecoration(
                  suffixIcon: Icon(
                    Icons.visibility_off_outlined,
                    color: Color(0xff999999),
                  ),
                  filled: true,
                  fillColor: Colors.white,
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Color(0xffE6E6E6)),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Color(0xff3669C9)),
                  ),

                  hintText: 'Enter your Password',
                ),
              ),
              SizedBox(height: 20),

              //input field  confirm password
              Text(
                'Confirm Password',
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
              ),
              TextFormField(
                decoration: InputDecoration(
                  suffixIcon: Icon(
                    Icons.visibility_off_outlined,
                    color: Color(0xff999999),
                  ),
                  filled: true,
                  fillColor: Colors.white,
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Color(0xffE6E6E6)),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Color(0xff3669C9)),
                  ),

                  hintText: 'Enter your Password',
                ),
              ),
              SizedBox(height: 30),

              ElevatedButton(
                onPressed: () {
                  Navigator.of(context).pushReplacement(
                    MaterialPageRoute(builder: (context) => NavBar(),)
                  );
                },
                style: ElevatedButton.styleFrom(
                  fixedSize: Size.fromHeight(50),
                  backgroundColor: Color(0xff3669C9),
                ),
                child: Text(
                  "Create Account",
                  style: TextStyle(fontSize: 16, color: Colors.white),
                ),
              ),
              SizedBox(height: 150),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Already have an account? ',
                    style: TextStyle(
                      color: Color(0xff999999),
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  GestureDetector(
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute(builder: (context) => signinscreen()),
                    ),
                    child: Text(
                      'Log In ',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                    ),
                  ),
                ],
              ),



            ],
          ),
        ),
      ),
    );
  }
}
