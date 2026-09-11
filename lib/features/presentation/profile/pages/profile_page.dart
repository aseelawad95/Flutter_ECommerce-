import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kashop/core/constants/app_colors.dart';
import 'package:kashop/core/helper_function/token_helper.dart';
import 'package:kashop/features/data/models/profile_model.dart';
import 'package:kashop/features/presentation/favorite/pages/favorite_page.dart';
import 'package:kashop/features/presentation/profile/bloc/editUser/edit_user_cubit.dart';
import 'package:kashop/features/presentation/profile/bloc/get_userby_id/get_userby_id_cubit.dart';
import 'package:kashop/features/presentation/profile/widgets/account_status_card.dart';
import 'package:kashop/features/presentation/profile/widgets/edit_profile_card.dart';
import 'package:kashop/features/presentation/profile/widgets/get_user_bloc_builder.dart';
import 'package:kashop/features/presentation/profile/widgets/logout_button.dart';
import 'package:kashop/features/presentation/profile/widgets/menu_card.dart';
import 'package:kashop/service_locator.dart';

class Spacing {
  Spacing._();

  static const xs = 4.0;
  static const sm = 8.0;
  static const md = 16.0;
  static const lg = 24.0;
}

class RadiusOption {
  RadiusOption._();

  static const card = 20.0;
  static const field = 14.0;
  static const button = 30.0;
}

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  String? userId;
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  bool isLoading = true;
  bool _isAccountActive = true;

  @override
  void initState() {
    _loadUserId();
    super.initState();
  }

  Future<void> _loadUserId() async {
    final id = await TokenHelper.getUserId();

    setState(() {
      userId = id;
      isLoading = false;
    });
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  void _onLogout() {
    // TODO: hook up to your auth/session logic.
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.thirdColor,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(
            horizontal: Spacing.md,
            vertical: Spacing.lg,
          ),
          children: [
            BlocProvider(
              create: (_) => sl<GetUserbyIdCubit>()..getUserById(userId ?? ""),
              child: BlocListener<GetUserbyIdCubit, GetUserbyIdState>(
                listener: (context, state) {
                  if (state is GetUserByIdLoaded) {
                    _nameController.text = state.user.userName;
                    _emailController.text = state.user.email;
                  }
                },
                child: GetUserBlocBuilderBody(),
              ),
            ),
            const SizedBox(height: Spacing.lg),
            BlocProvider(
              create: (_) => sl<EditUserCubit>(),
              child: Builder(
                builder: (context) {
                  return EditProfileCard(
                    nameController: _nameController,
                    emailController: _emailController,
                    onUpdate: () {
                      context.read<EditUserCubit>().editUser(
                        userId!,
                        UserModel(
                          id: userId!,
                          userName: _nameController.text,
                          email: _emailController.text,
                          phoneNumber: "",
                        ),
                      );
                    },
                  );
                }
              ),
            ),
            const SizedBox(height: Spacing.md),
            AccountStatusCard(
              isActive: _isAccountActive,
              onChanged: (value) => setState(() => _isAccountActive = value),
            ),
            const SizedBox(height: Spacing.md),
             MenuCard(
              onTap: () {
                // Navigate to the Saved Favorites page
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const FavoritePage()),
                );
              },
              icon: Icons.favorite_sharp,
              label: 'Saved Favorites',
            ),
            const SizedBox(height: Spacing.md),
            const MenuCard(
              icon: Icons.credit_card_outlined,
              label: 'Payment Methods',
            ),
            const SizedBox(height: Spacing.md),
            const MenuCard(icon: Icons.settings_outlined, label: 'Settings'),
            const SizedBox(height: Spacing.md),
            LogoutButton(onTap: _onLogout),
          ],
        ),
      ),
    );
  }
}