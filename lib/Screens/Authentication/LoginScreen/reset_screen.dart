
import 'package:flutter/material.dart';

import '../../../Widget/CustomWidget/custom_button.dart';

class ResetScreen extends StatefulWidget {
  const ResetScreen({super.key});

  @override
  State<ResetScreen> createState() => _ResetScreenState();
}

class _ResetScreenState extends State<ResetScreen> {


  void _showSuccessDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext dialogContext) {
        return Dialog(
          backgroundColor: Colors.transparent,
          child: _SuccessDialogContent(
            onLoginPressed: () {
              Navigator.of(dialogContext).pop();
            },
          ),
        );
      },
    );
  }
  @override
  Widget build(BuildContext context) {

    Size size =MediaQuery.of(context).size;

    return Scaffold(

      body: SingleChildScrollView(
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 114),
              Center(
                child: Column(
                  children: [
                    Text("Reset Password",style: TextStyle(color: Color(0xFF139F25),fontSize: 24,fontWeight: FontWeight.bold),
                    ),

                    SizedBox(height: 16),
                    Container(
                      height: 36,
                      width: 311,
                      child: Text("Please set a new password to secure your account and regain access",style: TextStyle(color: Color(0xFF757575),fontSize: 12,fontFamily: "Regular"),
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.center,
                      ),

                    ),
                  ],
                ),
              ),

              SizedBox(height: 36),

              Text(
                "Password",
                style: TextStyle(
                  color: Color(0xFF000000),
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.left,
              ),

              SizedBox(height: 8),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SizedBox(
                    height: 36,
                    width:408,
                    child: TextField(
                      keyboardType: TextInputType.emailAddress,
                      decoration: InputDecoration(
                        labelText: "Create a password",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        suffixIcon: Padding(
                          padding: EdgeInsets.only(right: 14),
                          child: Image.asset("assets/images/hide.png",
                            height: 16,
                            width: 16,
                            color: Color(0xFF6C7278),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 12),

              Text(
                "Confirm New Password",
                style: TextStyle(
                  color: Color(0xFF000000),
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.left,
              ),

              SizedBox(height: 8),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SizedBox(
                    height: 36,
                    width: 408,
                    child: TextField(
                      keyboardType: TextInputType.emailAddress,
                      decoration: InputDecoration(
                        labelText: "Re-enter your new password",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        suffixIcon: Padding(
                          padding: EdgeInsets.only(right: 14),
                          child: Image.asset("assets/images/hide.png",
                            height: 16,
                            width: 16,
                            color: Color(0xFF6C7278),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              SizedBox(height: 24),
              Center(
                child: GestureDetector(
                  onTap: (){
                    _showSuccessDialog();
                  },
                 child:
                 CustomButton(
                    alignment: Alignment.center,
                    height: 48,
                    width: 335,
                    backgroundColor: Color(0xFF139F25),
                    borderRadius: BorderRadius.circular(26),
                    text: "Save Changes",
                    color: Color(0xFFFFFFFF),
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    textAlign:TextAlign.center,

                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SuccessDialogContent extends StatelessWidget {
  final VoidCallback onLoginPressed;

  const _SuccessDialogContent({required this.onLoginPressed});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            height: 278,
            width: 341,
            decoration: BoxDecoration(
              color: const Color(0xFF139F25).withOpacity(0.1),
              shape: BoxShape.circle,
            ),

            child: const Icon(
              Icons.check_circle,
              color: Color(0xFF139F25),
              size: 60,
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            "Password Changed!",
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Color(0xFF139F25),
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 10),
          Container(
            height: 36,
            width: 293,
            child: Text("Log in to continue shopping and enjoy personalized offers",
              style: TextStyle(color: Color(0xFF757575),
                  fontSize: 12,
                  fontWeight: FontWeight.normal),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
            ),
          ),

          const SizedBox(height: 24),
          CustomButton(
            alignment: Alignment.center,
            height: 48,
            width: 293,
            backgroundColor: Color(0xFF139F25),
            borderRadius: BorderRadius.circular(26),
            text: "Login",
            color: Color(0xFFFFFFFF),
            fontSize: 16,
            fontWeight: FontWeight.bold,
            textAlign:TextAlign.center,
          ),
        ],
      ),
    );
  }
}
