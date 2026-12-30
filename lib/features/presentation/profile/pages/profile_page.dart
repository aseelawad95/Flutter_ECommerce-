import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kashop/core/helper_function/message_extension.dart';
import 'package:kashop/core/helper_function/responsive_extension.dart';
import 'package:kashop/core/helper_function/token_helper.dart';

import 'package:kashop/features/data/models/profile_model.dart';
import 'package:kashop/features/presentation/auth/pages/login_page.dart';
import 'package:kashop/features/presentation/favorite/pages/favorite_page.dart';
import 'package:kashop/features/presentation/profile/bloc/editUser/edit_user_cubit.dart';
import 'package:kashop/features/presentation/profile/bloc/get_userby_id/get_userby_id_cubit.dart';
import 'package:kashop/features/presentation/profile/widgets/account_status_card.dart';
import 'package:kashop/features/presentation/profile/widgets/edit_profile_card.dart';
import 'package:kashop/features/presentation/profile/widgets/get_user_bloc_builder.dart';
import 'package:kashop/features/presentation/profile/widgets/logout_button.dart';
import 'package:kashop/features/presentation/profile/widgets/menu_card.dart';
import 'package:kashop/service_locator.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();

  String? userId;
  bool isLoading = true;
  bool _isAccountActive = true;

  @override
  void initState() {
    super.initState();
    _loadUserId();
  }

  Future<void> _loadUserId() async {
    final id = await TokenHelper.getUserId();
    if (!mounted) return;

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

  Future<void> _onLogout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('token');
    if (!mounted) return;

    Navigator.of(context, rootNavigator: true).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const LoginPage()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(child: _body(context)),
    );
  }

  Widget _body(BuildContext context) {
    if (isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    final id = userId;
    if (id == null) {
      return Center(child: LogoutButton(onTap: _onLogout));
    }

    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => sl<GetUserbyIdCubit>()..getUserById(id)),
        BlocProvider(create: (_) => sl<EditUserCubit>()),
      ],
      child: SingleChildScrollView(
        padding: EdgeInsets.symmetric(
          horizontal: context.md,
          vertical: context.lg,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            BlocListener<GetUserbyIdCubit, GetUserbyIdState>(
              listener: (context, state) {
                if (state is GetUserByIdLoaded) {
                  _nameController.text = state.user.userName;
                  _emailController.text = state.user.email;
                }
              },
              child: GetUserBlocBuilderBody(),
            ),
            SizedBox(height: context.lg),
            _editCard(id),
            SizedBox(height: context.md),
            AccountStatusCard(
              isActive: _isAccountActive,
              onChanged: (value) => setState(() => _isAccountActive = value),
            ),
            SizedBox(height: context.md),
            MenuCard(
              icon: Icons.favorite_sharp,
              label: 'Saved Favorites',
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const FavoritePage()),
              ),
            ),
            SizedBox(height: context.md),
            const MenuCard(icon: Icons.settings_outlined, label: 'Settings'),
            SizedBox(height: context.md),
            LogoutButton(onTap: _onLogout),
          ],
        ),
      ),
    );
  }

  Widget _editCard(String id) {
    return Builder(
      builder: (context) {
        return EditProfileCard(
          nameController: _nameController,
          emailController: _emailController,
          onUpdate: () {
            final name = _nameController.text.trim();
            final email = _emailController.text.trim();

            if (name.isEmpty || email.isEmpty) {
              context.showMessage('Name and email are required.');
              return;
            }

            context.read<EditUserCubit>().editUser(
                  id,
                  UserModel(
                    id: id,
                    fullName: name,
                     userName: '',
                    email: email,
                    phoneNumber: "",
                  ),
                );
          },
        );
      },
    );
  }
}