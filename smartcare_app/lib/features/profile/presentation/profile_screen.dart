import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/network/api_client.dart';
import '../../../core/utils/validators.dart';
import '../../../shared/widgets/widgets.dart';
import '../../auth/presentation/controllers/auth_controller.dart';
import '../data/profile_repository.dart';
import '../domain/patient_profile.dart';

/// "My Profile" tab: view and edit personal details, and sign out.
class ProfileScreen extends ConsumerWidget {
  /// Creates the screen.
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My profile'),
        actions: [
          IconButton(
            tooltip: 'Sign out',
            icon: const Icon(Icons.logout_rounded),
            onPressed: () =>
                ref.read(authControllerProvider.notifier).signOut(),
          ),
        ],
      ),
      body: AsyncValueView<PatientProfile>(
        value: ref.watch(profileProvider),
        onRetry: () => ref.invalidate(profileProvider),
        data: (profile) => _ProfileForm(profile: profile),
      ),
    );
  }
}

/// The editable form, filled with the loaded [profile].
class _ProfileForm extends ConsumerStatefulWidget {
  /// Creates the form.
  const _ProfileForm({required this.profile});

  /// Values shown when the form opens.
  final PatientProfile profile;

  @override
  ConsumerState<_ProfileForm> createState() => _ProfileFormState();
}

/// Holds what the user is typing.
class _ProfileFormState extends ConsumerState<_ProfileForm> {
  final _formKey = GlobalKey<FormState>();
  late final _name = TextEditingController(text: widget.profile.fullName);
  late final _phone = TextEditingController(text: widget.profile.phone);
  late final _address = TextEditingController(text: widget.profile.address);
  late final _contactName =
      TextEditingController(text: widget.profile.emergencyContactName);
  late final _contactPhone =
      TextEditingController(text: widget.profile.emergencyContactPhone);
  late final _allergies =
      TextEditingController(text: widget.profile.allergies);
  late DateTime? _birth = widget.profile.dateOfBirth;
  late String? _gender = widget.profile.gender;
  late String? _bloodGroup = widget.profile.bloodGroup;
  bool _saving = false;

  /// Frees the text controllers.
  @override
  void dispose() {
    for (final controller in [
      _name,
      _phone,
      _address,
      _contactName,
      _contactPhone,
      _allergies,
    ]) {
      controller.dispose();
    }
    super.dispose();
  }

  /// Validates the form and saves it to the server.
  Future<void> _save() async {
    FocusScope.of(context).unfocus();
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);
    try {
      await ref.read(profileRepositoryProvider).update(
            PatientProfile(
              fullName: _name.text.trim(),
              email: widget.profile.email,
              dateOfBirth: _birth,
              gender: _gender,
              bloodGroup: _bloodGroup,
              phone: _phone.text,
              address: _address.text,
              emergencyContactName: _contactName.text,
              emergencyContactPhone: _contactPhone.text,
              allergies: _allergies.text,
            ),
          );
      if (!mounted) return;
      ref.invalidate(profileProvider);
      AppSnackBar.success(context, 'Profile saved');
    } on DioException catch (error) {
      if (mounted) AppSnackBar.error(context, apiErrorMessage(error));
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    const gap = SizedBox(height: 14);

    return Form(
      key: _formKey,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              widget.profile.email,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            gap,
            AppTextField(
              controller: _name,
              label: 'Full name',
              prefixIcon: Icons.person_outline_rounded,
              maxLength: 120,
              validator: Validators.minLength(2),
            ),
            gap,
            AppDateField(
              label: 'Date of birth',
              value: _birth,
              lastDate: DateTime.now(),
              onChanged: (date) => setState(() => _birth = date),
            ),
            gap,
            AppDropdownField<String>(
              label: 'Gender',
              value: _gender,
              items: const ['female', 'male', 'other'],
              itemLabel: (item) => item[0].toUpperCase() + item.substring(1),
              onChanged: (value) => setState(() => _gender = value),
            ),
            gap,
            AppDropdownField<String>(
              label: 'Blood group',
              value: _bloodGroup,
              items: const [
                'A+', 'A-', 'B+', 'B-', 'AB+', 'AB-', 'O+', 'O-', //
              ],
              itemLabel: (item) => item,
              onChanged: (value) => setState(() => _bloodGroup = value),
            ),
            gap,
            AppTextField(
              controller: _phone,
              label: 'Phone',
              prefixIcon: Icons.phone_outlined,
              keyboardType: TextInputType.phone,
              maxLength: 20,
            ),
            gap,
            AppTextField(
              controller: _address,
              label: 'Address',
              prefixIcon: Icons.home_outlined,
              maxLength: 255,
            ),
            gap,
            AppTextField(
              controller: _contactName,
              label: 'Emergency contact name',
              maxLength: 120,
            ),
            gap,
            AppTextField(
              controller: _contactPhone,
              label: 'Emergency contact phone',
              keyboardType: TextInputType.phone,
              maxLength: 20,
            ),
            gap,
            AppTextField(
              controller: _allergies,
              label: 'Allergies',
              maxLines: 3,
              maxLength: 2000,
            ),
            gap,
            AppButton(label: 'Save', onPressed: _save, isLoading: _saving),
          ],
        ),
      ),
    );
  }
}
