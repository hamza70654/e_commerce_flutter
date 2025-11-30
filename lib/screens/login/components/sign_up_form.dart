import 'package:Elbarakamarket/backend/schema/loyalty_point/loyalty_point_record.dart';
import 'package:Elbarakamarket/tools/internationalization.dart';
import 'package:Elbarakamarket/tools/nav/theme.dart';
import 'package:built_collection/built_collection.dart';
import 'package:flutter/material.dart';
import 'package:Elbarakamarket/components/custom_surfix_icon.dart';
import 'package:Elbarakamarket/components/default_button.dart';
import 'package:Elbarakamarket/components/form_error.dart';
import 'package:Elbarakamarket/screens/complete_profile/complete_profile_screen.dart';
import 'package:Elbarakamarket/tools/size_config.dart';
import 'package:go_router/go_router.dart';
import 'package:page_transition/page_transition.dart';

import '../../../auth/auth_util.dart';
import '../../../auth/credentials.dart';
import '../../../tools/constants.dart';
import '../../../tools/nav/routes.dart';
import '../../../tools/util.dart';

class SignUpForm extends StatefulWidget {
  @override
  _SignUpFormState createState() => _SignUpFormState();
}

class _SignUpFormState extends State<SignUpForm> {
  final _formKey = GlobalKey<FormState>();

  final _textFieldControllerEmail = TextEditingController();
  final _textFieldControllerPassword = TextEditingController();
  final _textFieldControllerConfirmPassword = TextEditingController();

  final FocusNode focusNodeEmail = FocusNode();
  final FocusNode focusNodePassword = FocusNode();
  final FocusNode focusNodeConfirmPassword = FocusNode();

  bool isHidden = true;
  bool isHiddenC = true;
  bool checkBox = false;
  final List<String?> errorsConfirmPassword = [];
  final List<String?> errorsPassword = [];
  final List<String?> errorsEmail = [];

  bool isLoading = false;
  void addError({String? error, required List<String?> list}) {
    if (!list.contains(error))
      setState(() {
        list.add(error!);
      });
  }

  void removeError({String? error, required List<String?> list}) {
    if (list.contains(error))
      setState(() {
        list.remove(error);
      });
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              child: CustomTextField(
                suffixIcon: CustomSurffixIcon(svgIcon: "assets/icons/Mail.svg"),
                textFieldController: _textFieldControllerEmail,
                focusNode: focusNodeEmail,
                labelText: 'Email',
                hintText: "Enter Your Email",
                onChanged: (value) {
                  if (value!.isNotEmpty) {
                    removeError(
                        error: "This field is required", list: errorsEmail);
                  }
                  // if (emailRegex.hasMatch(value)) {
                  //   removeError(
                  //       error: "Please enter a valid email", list: errorsEmail);
                  //   return "";
                  // }
                  return null;
                },
                validator: (value) {
                  if (value!.isEmpty) {
                    addError(
                        error: "This field is required", list: errorsEmail);
                    return "";
                  }
                  // if (!emailRegex.hasMatch(value)) {
                  //   addError(
                  //       error: "Please enter a valid email", list: errorsEmail);
                  //   return "";
                  // }
                  return null;
                },
              ),
            ),
            FormError(errors: errorsEmail),
            SizedBox(height: getProportionateScreenHeight(context, 30)),
            Container(
              child: CustomTextField(
                obscureText: isHidden,
                suffixIcon: InkWell(
                  onTap: () {
                    setState(() {
                      isHidden = !isHidden;
                    });
                  },
                  child: CustomSurffixIcon(
                      svgIcon: isHidden
                          ? 'assets/icons/eye.svg'
                          : 'assets/icons/eye-slash.svg'),
                ),
                textFieldController: _textFieldControllerPassword,
                focusNode: focusNodePassword,
                labelText: 'Password',
                hintText: "Enter Your Password",
                onChanged: (value) {
                  if (value!.isNotEmpty) {
                    removeError(
                        error: "This field is required", list: errorsPassword);
                  }
                  if (value.length >= 8) {
                    removeError(
                        error: "At least 8 characters", list: errorsPassword);
                  }
                  return null;
                },
                validator: (value) {
                  if (value!.isEmpty) {
                    addError(
                        error: "This field is required", list: errorsPassword);
                    return "";
                  }
                  if (value.length < 8) {
                    removeError(
                        error: "At least 8 characters", list: errorsPassword);
                  }

                  return null;
                },
              ),
            ),
            FormError(errors: errorsPassword),
            SizedBox(height: getProportionateScreenHeight(context, 30)),
            Container(
              child: CustomTextField(
                obscureText: isHiddenC,
                suffixIcon: InkWell(
                  onTap: () {
                    setState(() {
                      isHiddenC = !isHiddenC;
                    });
                  },
                  child: CustomSurffixIcon(
                      svgIcon: isHiddenC
                          ? 'assets/icons/eye.svg'
                          : 'assets/icons/eye-slash.svg'),
                ),
                textFieldController: _textFieldControllerConfirmPassword,
                focusNode: focusNodeEmail,
                labelText: 'Confirm Password',
                hintText: "Re-Enter Your Password",
                onChanged: (value) {
                  if (value!.isNotEmpty) {
                    removeError(
                        error: "This field is required",
                        list: errorsConfirmPassword);
                  }

                  if (value == _textFieldControllerPassword.text) {
                    removeError(
                        error: "Passwords do not match.",
                        list: errorsConfirmPassword);
                    return "";
                  }
                  return null;
                },
                validator: (value) {
                  if (value!.isEmpty) {
                    addError(
                        error: "This field is required",
                        list: errorsConfirmPassword);
                    return "";
                  }

                  if (value != _textFieldControllerPassword.text) {
                    addError(
                        error: "Passwords do not match.",
                        list: errorsConfirmPassword);
                    return "";
                  }
                  return null;
                },
              ),
            ),
            FormError(errors: errorsConfirmPassword),
            SizedBox(height: getProportionateScreenHeight(context, 40)),
            Container(
              width: MediaQuery.sizeOf(context).width,
              height: getProportionateScreenHeight(context, 50),
              child: DefaultButton(
                isLoading: isLoading,
                text: MyLocalizations.of(context).getText('R7gI4'),
                press: () async {
                  print(
                    'gey ${_formKey.currentState!.validate()}',
                  );
                  if (_formKey.currentState!.validate()) {
                    setState(() {
                      isLoading = true;
                    });
                    _formKey.currentState!.save();
                    GoRouter.of(context).prepareAuthEvent();
                    try {
                      final user = await createAccountWithEmail(
                        context,
                        _textFieldControllerEmail.text,
                        _textFieldControllerPassword.text,
                      );

                      if (user == null) {
                        setState(() {
                          isLoading = false;
                        });
                        return;
                      }

                      await sendEmailVerification();

                      final loyaltyDoc = createLoyaltyPointRecordData(
                        clientId: currentUserReference,
                        createdAt: getCurrentTimestamp,
                      );
                      await LoyaltyPointRecord.collection.add(loyaltyDoc);
                      context.goNamedAuth('CompleteProfile', context.mounted,
                          extra: <String, dynamic>{
                            kTransitionInfoKey: TransitionInfo(
                                hasTransition: true,
                                duration: kAnimationDuration,
                                transitionType:
                                    PageTransitionType.rightToLeftWithFade)
                          });
                      setState(() {
                        isLoading = false;
                      });
                    } catch (e) {
                      print(e.toString());
                      setState(() {
                        isLoading = false;
                      });
                    }
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
