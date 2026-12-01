import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // backgroundColor: Colors.purpleAccent,
      body: Stack(
        children: [
          SizedBox(
            height: MediaQuery.of(context).size.height * 0.795,
            width: double.infinity,
          ),
          Container(
            height: MediaQuery.of(context).size.height * 0.409,
            width: double.infinity,

            decoration: BoxDecoration(
              color: Color(0xFFC84C13),
              borderRadius: BorderRadius.circular(25),
            ),
            alignment: Alignment(0, -0.35),
            child: Text(
              "Sign In",
              style: GoogleFonts.jainiPurva(
                fontWeight: FontWeight.w700,
                fontSize: 40,
                color: Color(0xFFFFFFFF),
              ),
            ),
          ),
          Positioned(
            top: MediaQuery.of(context).size.height * 0.311,
            left: MediaQuery.of(context).size.width * 0.072,
            right: MediaQuery.of(context).size.width * 0.075,
            // bottom:MediaQuery.of(context).size.height*0.20 ,
            bottom: 0,
            //if we not give bottom then if i want much widget then its increase height automatically
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 30),
              decoration: BoxDecoration(
                color: const Color(0xFFD9D9D9),
                borderRadius: BorderRadius.circular(50),
              ),
              child: Column(

                children: [
                  Text(
                    'Welcome back',
                    style: GoogleFonts.inter(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFFC84C13),

                    ),
                  ),
                  SizedBox(height: MediaQuery.of(context).size.height * 0.058),

                  Padding(
                      padding: EdgeInsets.symmetric(horizontal: 10),
                    child:   TextField(
                      decoration: InputDecoration(
                          hintText: "email",
                          hintStyle: GoogleFonts.poppins(
                              fontSize: 15,
                              color: Color(0xFF000000)
                          ),
                          isDense: true,
                          contentPadding: EdgeInsets.only(top: 0,bottom: 0),
                          enabledBorder: UnderlineInputBorder(
                              borderSide: BorderSide(
                                color: Color(0xFF000000),
                                width: 1.5,
                              )
                          )
                      ),
                    ),
                  ),

                  SizedBox(height: 38),

                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 10),
                    child:   TextField(
                      obscureText: true,
                      decoration: InputDecoration(
                          hintText: "password",
                          hintStyle: GoogleFonts.poppins(
                              fontSize: 15,
                              color: Color(0xFF000000)
                          ),
                          isDense: true,
                          contentPadding: EdgeInsets.only(top: 0,bottom: 0),
                          enabledBorder: UnderlineInputBorder(
                              borderSide: BorderSide(
                                color: Color(0xFF000000),
                                width: 1.5,
                              ),
                          ),
                      ),
                    ),
                  ),
                  SizedBox(height: 8),
                  Padding(
                      padding: EdgeInsetsGeometry.only(right: 10),
                    child:Align(
                      alignment: Alignment.centerRight,
                      child: Text(
                        "Forgot Password",
                        style: GoogleFonts.inter(
                          fontSize: 12,
                          fontWeight: FontWeight.w900,

                        )
                      ),
                    )
                  ),
                  SizedBox(height: 70),
                 SizedBox(
                   width: double.infinity,
                   height: 35,
                   child:  ElevatedButton(
                       onPressed: (){},
                       style: ElevatedButton.styleFrom(
                         backgroundColor:Color(0xFFC84C13),
                         shape: RoundedRectangleBorder(
                           borderRadius: BorderRadius.circular(29),
                         ),

                       ),
                     child: Text(
                       "login",
                       style: GoogleFonts.inter(
                         fontWeight: FontWeight.w500,
                         fontSize: 20,
                         color: Color(0xFFFFFFFF),
                       ),
                     ),
                        ),
                 ),
                  SizedBox(height: 16),
                  Padding(
                    padding: EdgeInsets.only(left: 80),
                    child: Text.rich(
                      TextSpan(
                        text: "don't have an account?",
                        children: [
                          TextSpan(
                            text: "sign up",
                            style: GoogleFonts.inter(
                              fontSize: 14,
                              fontWeight: FontWeight.w900,
                            )
                          )
                        ]
                      )
                    ),
                  )



                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
