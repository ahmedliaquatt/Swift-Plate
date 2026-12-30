import 'package:material_ui/material_ui.dart';
import 'package:swift_plate/domain/constants/app_colors.dart';
import 'package:swift_plate/view/sign_up/sign_up_screen.dart';
import 'package:swift_plate/view/widgets/custom_btn.dart';
import 'package:swift_plate/view/widgets/custom_text_form_field.dart';
import 'package:swift_plate/view/widgets/ui_helper.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  bool obscurePassword = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgColor,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  UiHelper.customText(
                    text: 'Welcome Back!',
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                  ),

                  UiHelper.customText(text: 'Login to continue', fontSize: 16),

                  const SizedBox(height: 20),

                  CustomTextFormField(
                    obscureText: false,
                    controller: emailController,
                    textInputType: TextInputType.emailAddress,
                    hintText: 'Enter Your Email',
                    prefixIcon: Icons.mail,
                    filled: true,
                  ),

                  const SizedBox(height: 30),

                  CustomTextFormField(
                    obscureText: obscurePassword,
                    controller: passwordController,
                    textInputType: TextInputType.visiblePassword,
                    hintText: 'Enter Your Password',
                    prefixIcon: Icons.lock_outlined,
                    filled: true,
                    suffixIcon: obscurePassword
                        ? Icons.visibility
                        : Icons.visibility_off,

                    onSuffixTap: () {
                      setState(() {
                        obscurePassword = !obscurePassword;
                      });
                    },
                  ),
                  SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      GestureDetector(
                        onTap: () {},
                        child: UiHelper.customText(
                          text: "Forgot Password? ",
                          fontSize: 12,
                          color: AppColors.buttonBgColor,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 30),

                  CustomBtn(
                    mWidth: double.infinity,
                    mHeight: 55,
                    text: 'LOGIN',
                    onTap: () {},
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
      floatingActionButton: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          UiHelper.customText(
            text: "Don't have an account?",
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
          SizedBox(width: 10),
          GestureDetector(
            onTap: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => SignUpScreen()),
              );
            },
            child: UiHelper.customText(
              text: "Sign Up",
              fontSize: 16,
              color: AppColors.buttonBgColor,
            ),
          ),
        ],
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}
