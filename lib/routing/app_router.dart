import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:goethe_teachers_mobile_app/features/authentication/presentation/forgot_password/forgot_password_view.dart';
import 'package:goethe_teachers_mobile_app/features/authentication/presentation/login/login_view.dart';
import 'package:goethe_teachers_mobile_app/features/authentication/presentation/welcome_page.dart';
import 'package:goethe_teachers_mobile_app/features/bottom%20navigation/presentation/bottom_navigation.dart';
import 'package:goethe_teachers_mobile_app/features/home/model/ui/add_new_task_extra_model.dart';
import 'package:goethe_teachers_mobile_app/features/home/presentation/add_new_task/add_new_task_view.dart';
import 'package:goethe_teachers_mobile_app/features/home/presentation/home/home_view.dart';
import 'package:goethe_teachers_mobile_app/features/notification/presentation/acknowledgement/acknowledgement_view.dart';
import 'package:goethe_teachers_mobile_app/features/notification/presentation/notification/notification_view.dart';
import 'package:goethe_teachers_mobile_app/features/profile/model/models/web_site_static_texts_model.dart';
import 'package:goethe_teachers_mobile_app/features/profile/model/ui/add_allowance_extra_model.dart';
import 'package:goethe_teachers_mobile_app/features/profile/presentation/add_new_allowance/add_new_allowance_view.dart';
import 'package:goethe_teachers_mobile_app/features/profile/presentation/allowance/allowance_view.dart';
import 'package:goethe_teachers_mobile_app/features/profile/presentation/personal_information/personal_information_view.dart';
import 'package:goethe_teachers_mobile_app/features/profile/presentation/personal_information_edit/personal_information_edit_view.dart';
import 'package:goethe_teachers_mobile_app/features/profile/presentation/privacy_policy/privacy_policy_view.dart';
import 'package:goethe_teachers_mobile_app/features/profile/presentation/terms_and_conditions/terms_and_conditions_view.dart';
import 'package:goethe_teachers_mobile_app/features/remuneration/presentation/remuneration/remuneration_view.dart';
import 'package:goethe_teachers_mobile_app/routing/router_transition.dart';

import '../features/authentication/data/auth_local_user_repo.dart';
import '../features/authentication/model/user.dart';
import '../features/notification/model/ui/acknowledgement_extra_model.dart';
import '../features/profile/presentation/profile_page/profile_view.dart';

enum AppRoute {
  login,
  welcomepage,
  forgotpassword,
  home,
  profile,
  personalInformation,
  privacypolicy,
  termsAndConditions,
  personalInformationEdit,
  remuneration,
  notification,
  addNewTask,
  allowance,
  addNewAllowance,
  acknowledgement,
}

final router =
    GoRouter(initialLocation: '/', debugLogDiagnostics: true, routes: [
  GoRoute(
      path: '/',
      name: AppRoute.welcomepage.name,
      builder: (context, state) => const WelcomaePage(),
      redirect: (context, state) async {
        if (state.uri.toString() == '/login') {
          AuthLocalUserRepo _authLocalRepo = AuthLocalUserRepo();
          User? user = await _authLocalRepo.getUser();
          if (user != null) {
            return '/home';
          }
        }
        return null;
      },
      routes: [
        GoRoute(
            path: 'login',
            name: AppRoute.login.name,
            builder: (context, state) => LoginView()),
        GoRoute(
            path: 'forgotpassword',
            name: AppRoute.forgotpassword.name,
            builder: (context, state) => ForgotPasswordView()),
      ]),
  ShellRoute(
      builder: (context, state, child) => AppBottomNavigation(child),
      routes: [
        GoRoute(
            path: '/home',
            name: AppRoute.home.name,
            builder: (context, state) => const HomeView(),
            pageBuilder: (context, state) => buildPageWithDefaultTransition(
                context: context, state: state, child: const HomeView()),
            routes: [
              GoRoute(
                path: 'addNewTask',
                name: AppRoute.addNewTask.name,
                builder: (BuildContext context, GoRouterState state) {
                  AddNewTaskExtraModel addNewTaskData =
                      state.extra as AddNewTaskExtraModel;
                  if (addNewTaskData.additionalTask != null) {
                    return AddNewTaskView(
                        homeController: addNewTaskData.homeController!,
                        additionalTask: addNewTaskData.additionalTask!);
                  } else {
                    return AddNewTaskView(
                      homeController: addNewTaskData.homeController!,
                    );
                  }
                },
              ),
            ]),
        GoRoute(
          path: '/remuneration',
          name: AppRoute.remuneration.name,
          builder: (context, state) => const RemunerationView(),
          pageBuilder: (context, state) => buildPageWithDefaultTransition(
              context: context, state: state, child: const RemunerationView()),
        ),
        GoRoute(
            path: '/notification',
            name: AppRoute.notification.name,
            builder: (context, state) => NotificationView(),
            pageBuilder: (context, state) => buildPageWithDefaultTransition(
                context: context, state: state, child: NotificationView()),
            routes: [
              GoRoute(
                path: 'acknowledgement',
                name: AppRoute.acknowledgement.name,
                builder: (BuildContext context, GoRouterState state) {
                  AcknowledgementExtraModel acknowledgementData =
                      state.extra as AcknowledgementExtraModel;
                  return AcknowledgementView(
                    notification: acknowledgementData.notification!,
                    notificationController:
                        acknowledgementData.notificationController!,
                  );
                },
              ),
            ]),
        GoRoute(
            path: '/profile',
            name: AppRoute.profile.name,
            builder: (context, state) => const ProfileView(),
            pageBuilder: (context, state) => buildPageWithDefaultTransition(
                context: context, state: state, child: ProfileView()),
            routes: [
              GoRoute(
                  path: 'personalInformation',
                  name: AppRoute.personalInformation.name,
                  builder: (BuildContext context, GoRouterState state) {
                    return const PersonalInformationView();
                  },
                  routes: [
                    GoRoute(
                      path: 'personalInformationEdit',
                      name: AppRoute.personalInformationEdit.name,
                      builder: (BuildContext context, GoRouterState state) {
                        return const PersonalInformationEditView();
                      },
                    ),
                  ]),
              GoRoute(
                  path: 'allowance',
                  name: AppRoute.allowance.name,
                  builder: (BuildContext context, GoRouterState state) {
                    return const AllowanceView();
                  },
                  routes: [
                    GoRoute(
                      path: 'addNewAllowance',
                      name: AppRoute.addNewAllowance.name,
                      builder: (BuildContext context, GoRouterState state) {
                        //return const AddNewAllowanceView();
                        AddNewAllowanceExtraModel allowenceDataExta =
                            state.extra as AddNewAllowanceExtraModel;
                        if (allowenceDataExta.allowance != null) {
                          return AddNewAllowanceView(
                              allowanceController:
                                  allowenceDataExta.allowanceController!,
                              allowanceData: allowenceDataExta.allowance!);
                        } else {
                          return AddNewAllowanceView(
                            allowanceController:
                                allowenceDataExta.allowanceController!,
                          );
                        }
                      },
                    ),
                  ]),
              GoRoute(
                path: 'privacypolicy',
                name: AppRoute.privacypolicy.name,
                builder: (BuildContext context, GoRouterState state) {
                  WebsiteStaticTextsModel privacypolicyDt =
                      state.extra as WebsiteStaticTextsModel;
                  return PrivacyPolicyView(
                    privacyPolicyData: privacypolicyDt,
                  );
                },
              ),
              GoRoute(
                path: 'termsAndConditions',
                name: AppRoute.termsAndConditions.name,
                builder: (BuildContext context, GoRouterState state) {
                  WebsiteStaticTextsModel termsAndConditionsDt =
                      state.extra as WebsiteStaticTextsModel;
                  return TermsAndConditionsView(
                    termsAndConditionsData: termsAndConditionsDt,
                  );
                },
              ),
            ])
      ]),
]);
