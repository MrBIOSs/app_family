import 'package:flutter/material.dart';

import '../../../../repositories/auth_repository.dart';
import '../../../../ui/constants/app_colors.dart';
import '../../../../ui/widgets/widgets.dart';

class PersonalInfoStep extends StatefulWidget {
  const PersonalInfoStep({super.key, required this.onComplete});
  final VoidCallback onComplete;

  @override
  State<PersonalInfoStep> createState() => PersonalInfoStepState();
}

class PersonalInfoStepState extends State<PersonalInfoStep> {
  final _authRepository = AuthRepository();
  final _nameController = TextEditingController();
  final _dateController = TextEditingController();
  final _emailController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  DateTime? _selectedDate;
  bool isMale = true;

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        children: [
          const SizedBox(height: 20),
          Container(
            height: 32,
            decoration: BoxDecoration(
              color: AppColors.secondaryButton,
              borderRadius: .circular(50),
            ),
            child: Row(
              children: [
                GenderOption(
                  text: 'Муж',
                  isSelected: isMale,
                  onTap: () => setState(() => isMale = true),
                ),
                GenderOption(
                  text: 'Жен',
                  isSelected: !isMale,
                  onTap: () => setState(() => isMale = false),
                ),
              ],
            ),
          ),
          const SizedBox(height: 32),
          AppTextField(
            controller: _nameController,
            label: 'Имя',
            hintText: 'Как вы хотите чтобы вас называли',
            isRequired: true,
            keyboardType: .name,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Поле не должно быть пустым';
              }
              
              return null;
            },
          ),
          const SizedBox(height: 16),
          GestureDetector(
            onTap: _selectDate,
            child: AbsorbPointer(
              child: AppTextField(
                controller: _dateController,
                label: 'Дата рождения',
                hintText: 'Важно указать точную дату',
                keyboardType: .datetime,
                isRequired: true,
              ),
            ),
          ),
          const SizedBox(height: 16),
          AppTextField(
            controller: _emailController,
            label: 'Email',
            keyboardType: .emailAddress,
            isRequired: true,
            validator: (value) {
              if (value == null || !value.contains('@')) {
                return 'Введите корректный email';
              }
              if (_authRepository.verifiedUserEmail == value.trim().toLowerCase()) {
                return 'Пользователь уже существует';
              }

              return null;
            },
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Future<void> _selectDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime(2000),
      firstDate: DateTime(1950),
      lastDate: DateTime.now(),
    );
    if (picked != null && picked != _selectedDate) {
      var day = picked.day.toString().padLeft(2, '0');
      var month = picked.month.toString().padLeft(2, '0');

      setState(() {
        _selectedDate = picked;
        _dateController.text = '$day.$month.${picked.year}';
      });
    }
  }

  Future<void> submitForm() async {
    if (!_formKey.currentState!.validate()) return;
    if (_selectedDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Пожалуйста, выберите дату рождения')),
      );
      return;
    }

    await _authRepository.savePersonalInfo(
      name: _nameController.text,
      gender: isMale ? 'Муж' : 'Жен',
      birthDate: _selectedDate!,
    );
    _authRepository.saveEmail(_emailController.text);
    widget.onComplete();
  }


  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _dateController.dispose();
    super.dispose();
  }
}