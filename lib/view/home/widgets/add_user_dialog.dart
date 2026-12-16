import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';
import 'package:total_xtest/bloc/user/user_bloc.dart';
import 'package:total_xtest/bloc/user/user_event.dart';
import 'package:total_xtest/core/constants/app_assets.dart';
import 'package:total_xtest/core/theme/app_colors.dart';
import 'package:total_xtest/core/utils/image_compressor.dart';
import 'package:total_xtest/model/user_model.dart';

class AddUserDialog extends StatefulWidget {
  const AddUserDialog({super.key});

  static Future<void> show(BuildContext context) {
    return showDialog<void>(
      context: context,
      barrierColor: Colors.black.withValues(alpha: 0.72),
      builder: (_) => const AddUserDialog(),
    );
  }

  @override
  State<AddUserDialog> createState() => _AddUserDialogState();
}

class _AddUserDialogState extends State<AddUserDialog> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _ageController = TextEditingController();
  final _picker = ImagePicker();

  Uint8List? _imageBytes;
  String _imageBase64 = '';
  bool _showImageError = false;
  bool _submitted = false;
  bool _isPickingImage = false;

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _ageController.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    FocusManager.instance.primaryFocus?.unfocus();
    final file = await _picker.pickImage(
      source: ImageSource.gallery,
      maxWidth: 500,
      imageQuality: 50,
      requestFullMetadata: false,
    );
    if (file == null) return;
    setState(() => _isPickingImage = true);
    try {
      final rawBytes = await file.readAsBytes();
      final bytes = await ImageCompressor.compress(rawBytes);
      if (!mounted) return;
      setState(() {
        _imageBytes = bytes;
        _imageBase64 = base64Encode(bytes);
        _showImageError = false;
      });
    } finally {
      if (mounted) {
        setState(() => _isPickingImage = false);
      }
    }
  }

  void _onSave() {
    setState(() => _submitted = true);
    final isFormValid = _formKey.currentState?.validate() ?? false;
    if (_imageBase64.isEmpty) {
      setState(() => _showImageError = true);
      return;
    }
    if (!isFormValid) return;

    final user = UserModel(
      name: _nameController.text.trim(),
      phone: _phoneController.text.trim(),
      age: int.parse(_ageController.text.trim()),
      imageBase64: _imageBase64,
    );

    context.read<UserBloc>().add(AddUserEvent(user));
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: AppColors.background,
      insetPadding: EdgeInsets.symmetric(horizontal: 12.w),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 18.h),
          child: Form(
            key: _formKey,
            autovalidateMode: _submitted
                ? AutovalidateMode.onUserInteraction
                : AutovalidateMode.disabled,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Add A New User',
                  style: GoogleFonts.montserrat(
                    fontWeight: FontWeight.w600,
                    fontSize: 13.sp,
                    height: 23 / 13,
                    color: AppColors.black,
                  ),
                ),
                SizedBox(height: 12.h),
                Center(
                  child: GestureDetector(
                    onTap: _isPickingImage ? null : _pickImage,
                    child: SizedBox(
                      width: 84.w,
                      height: 78.w,
                      child: Stack(
                        clipBehavior: Clip.none,
                        alignment: Alignment.topCenter,
                        children: [
                          if (_imageBytes != null)
                            ClipOval(
                              child: Image.memory(
                                _imageBytes!,
                                width: 75.w,
                                height: 75.w,
                                fit: BoxFit.cover,
                              ),
                            )
                          else
                            Image.asset(
                              AppAssets.userPlaceholder,
                              width: 75.w,
                              height: 75.w,
                              fit: BoxFit.contain,
                              gaplessPlayback: true,
                            ),
                          if (_isPickingImage)
                            Container(
                              width: 75.w,
                              height: 75.w,
                              decoration: BoxDecoration(
                                color: AppColors.background.withValues(
                                  alpha: 0.65,
                                ),
                                shape: BoxShape.circle,
                              ),
                              alignment: Alignment.center,
                              child: SizedBox(
                                width: 16.w,
                                height: 16.w,
                                child: CircularProgressIndicator(
                                  strokeWidth: 1.8.w,
                                  color: AppColors.buttonBorder,
                                ),
                              ),
                            ),
                          Positioned(
                            bottom: 0,
                            child: Image.asset(
                              AppAssets.ellipse48,
                              width: 82.w,
                              fit: BoxFit.contain,
                              gaplessPlayback: true,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                if (_showImageError) ...[
                  SizedBox(height: 6.h),
                  Center(
                    child: Text(
                      'Please select an image',
                      style: GoogleFonts.montserrat(
                        fontWeight: FontWeight.w400,
                        fontSize: 11.sp,
                        color: Colors.red.shade700,
                      ),
                    ),
                  ),
                ],
                SizedBox(height: 12.h),
                const _FieldLabel('Name'),
                SizedBox(height: 4.h),
                _DialogTextField(
                  controller: _nameController,
                  hintText: 'Enter name',
                  keyboardType: TextInputType.name,
                  textCapitalization: TextCapitalization.words,
                  inputFormatters: [_CapitalizeWordsFormatter()],
                  validator: (v) {
                    final value = v?.trim() ?? '';
                    if (value.isEmpty) return 'Please enter name';
                    if (value.length < 2) {
                      return 'Name must be at least 2 characters';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 10.h),
                const _FieldLabel('Age'),
                SizedBox(height: 4.h),
                _DialogTextField(
                  controller: _ageController,
                  hintText: 'Enter your age',
                  keyboardType: TextInputType.number,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                    LengthLimitingTextInputFormatter(3),
                  ],
                  validator: (v) {
                    final value = v?.trim() ?? '';
                    if (value.isEmpty) return 'Please enter your age';
                    final age = int.tryParse(value);
                    if (age == null || age <= 0 || age > 120) {
                      return 'Enter a valid age (1–120)';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 10.h),
                const _FieldLabel('Contact Number'),
                SizedBox(height: 4.h),
                _DialogTextField(
                  controller: _phoneController,
                  hintText: 'Enter contact number',
                  keyboardType: TextInputType.number,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                    LengthLimitingTextInputFormatter(10),
                  ],
                  validator: (v) {
                    final value = v?.trim() ?? '';
                    if (value.isEmpty) return 'Please enter contact number';
                    if (value.length < 10) {
                      return 'Enter a valid 10-digit contact number';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 18.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Opacity(
                      opacity: 0.5,
                      child: SizedBox(
                        width: 95.w,
                        height: 28.h,
                        child: ElevatedButton(
                          onPressed: () => Navigator.of(context).pop(),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.cancelButtonBg,
                            foregroundColor: AppColors.black,
                            elevation: 0,
                            padding: EdgeInsets.zero,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8.r),
                            ),
                          ),
                          child: Text(
                            'Cancel',
                            style: GoogleFonts.montserrat(
                              fontWeight: FontWeight.w500,
                              fontSize: 12.sp,
                              height: 1.0,
                              color: AppColors.black,
                            ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 8.w),
                    SizedBox(
                      width: 95.w,
                      height: 28.h,
                      child: ElevatedButton(
                        onPressed: _onSave,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primaryBlue,
                          foregroundColor: AppColors.background,
                          elevation: 0,
                          padding: EdgeInsets.zero,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8.r),
                          ),
                        ),
                        child: Text(
                          'Save',
                          style: GoogleFonts.montserrat(
                            fontWeight: FontWeight.w500,
                            fontSize: 12.sp,
                            height: 1.0,
                            color: AppColors.background,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _FieldLabel extends StatelessWidget {
  const _FieldLabel(this.text);
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(left: 4.w),
      child: Text(
        text,
        style: GoogleFonts.montserrat(
          fontWeight: FontWeight.w400,
          fontSize: 12.sp,
          height: 23 / 12,
          color: AppColors.textPrimary.withValues(alpha: 0.65),
        ),
      ),
    );
  }
}

class _DialogTextField extends StatelessWidget {
  const _DialogTextField({
    required this.controller,
    required this.hintText,
    required this.keyboardType,
    this.textCapitalization = TextCapitalization.none,
    this.inputFormatters,
    this.validator,
  });

  final TextEditingController controller;
  final String hintText;
  final TextInputType keyboardType;
  final TextCapitalization textCapitalization;
  final List<TextInputFormatter>? inputFormatters;
  final String? Function(String?)? validator;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 323.w,
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        textCapitalization: textCapitalization,
        inputFormatters: inputFormatters,
        validator: validator,
        style: GoogleFonts.montserrat(
          fontWeight: FontWeight.w500,
          fontSize: 14.sp,
          height: 1.2,
          color: AppColors.textPrimary,
        ),
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: GoogleFonts.montserrat(
            fontWeight: FontWeight.w500,
            fontSize: 14.sp,
            height: 1.2,
            color: AppColors.textPrimary.withValues(alpha: 0.45),
          ),
          isDense: true,
          contentPadding:
              EdgeInsets.symmetric(horizontal: 14.w, vertical: 15.h),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8.r),
            borderSide: BorderSide(
              color: AppColors.searchBorder.withValues(alpha: 0.3),
              width: 1.w,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8.r),
            borderSide: BorderSide(
              color: AppColors.primaryBlue,
              width: 1.w,
            ),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8.r),
            borderSide: BorderSide(
              color: AppColors.searchBorder.withValues(alpha: 0.3),
              width: 1.w,
            ),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8.r),
            borderSide: BorderSide(
              color: AppColors.primaryBlue,
              width: 1.w,
            ),
          ),
        ),
      ),
    );
  }
}

class _CapitalizeWordsFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final text = newValue.text;
    if (text.isEmpty) return newValue;

    final buffer = StringBuffer();
    for (var i = 0; i < text.length; i++) {
      final char = text[i];
      if (i == 0 || text[i - 1] == ' ') {
        buffer.write(char.toUpperCase());
      } else {
        buffer.write(char);
      }
    }

    return newValue.copyWith(
      text: buffer.toString(),
      selection: newValue.selection,
    );
  }
}
