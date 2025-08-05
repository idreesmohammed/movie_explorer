import 'package:flutter/material.dart';
import 'package:movie_explorer/src/utils/global_constants.dart';
import 'package:movie_explorer/src/utils/global_style.dart';
import 'package:movie_explorer/src/utils/global_theming.dart';
import 'package:movie_explorer/src/view/movie_explorer_landing_page.dart';
import 'package:movie_explorer/src/view_model/login_provider_view_model.dart';
import 'package:provider/provider.dart';

class UserLoginView extends StatefulWidget {
  const UserLoginView({super.key});

  @override
  State<UserLoginView> createState() => _UserLoginViewState();
}

class _UserLoginViewState extends State<UserLoginView> {
  @override
  Widget build(BuildContext context) {
    final loginProvider = context.watch<LoginProviderViewModel>();
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 15,
          children: [
            Text(GlobalConstants.login, style: GlobalStyle.loginStyle),
            Text(
              GlobalConstants.pleaseSignInToContinue,
              style: GlobalStyle.signInPromptStyle,
            ),
            customFormField(
              context,
              GlobalConstants.pleaseEnterUserName,
              loginProvider,
            ),
            customFormField(
              context,
              GlobalConstants.pleaseEnterPass,

              loginProvider,
              isPassword: true,
            ),
            OutlinedButton(
              onPressed: () {
                bool isLoggedIn = loginProvider.validateFields(context);
                if (isLoggedIn) {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) => MoviewExplorerLandingPage(),
                    ),
                  );
                  loginProvider.clearFields();
                }
              },
              style: OutlinedButton.styleFrom(
                side: BorderSide(color: GlobalTheming.white),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                padding: EdgeInsets.symmetric(horizontal: 32, vertical: 12),
              ),
              child: Text(
                GlobalConstants.login,
                style: GlobalStyle.formFieldHintStyle,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Card customFormField(
    BuildContext context,
    String hint,
    LoginProviderViewModel provider, {
    bool isPassword = false,
  }) {
    return Card(
      elevation: 5,
      child: SizedBox(
        height: 60,
        width: MediaQuery.sizeOf(context).width * 0.85,
        child: Center(
          child: TextFormField(
            obscureText: isPassword && provider.isPassVisible,
            controller: isPassword ? provider.password : provider.userId,
            decoration: InputDecoration(
              contentPadding: EdgeInsets.only(
                left: 10,
                top: !isPassword ? 0 : 10,
              ),
              border: InputBorder.none,
              hintText: hint,
              suffixIcon: isPassword
                  ? IconButton(
                      onPressed: () => provider.isVisible(),
                      icon: Icon(
                        provider.isPassVisible
                            ? Icons.visibility
                            : Icons.visibility_off,
                      ),
                    )
                  : null,
            ),
          ),
        ),
      ),
    );
  }
}
