import 'package:get/get.dart';
import 'package:rpl1_getx/app/modules/form_page/views/results_screen_view.dart';

class FormPageController extends GetxController {
  RxString name = ''.obs;
  RxString gender = ''.obs;
  Rxn<DateTime> dateOfBirth = Rxn<DateTime>();
  RxString phone = ''.obs;

  //validasi
  RxString nameError = ''.obs;
  RxString genderError = ''.obs;
  RxString dateOfBirtherror = ''.obs;
  RxString phoneError = ''.obs;

  void validateName({required String name}) {
    if (name.length < 3) {
      nameError.value = 'Nama Minimal Tiga Karakter';
    } else {
      nameError.value = '';
    }
  }

  void validateGender({required String jenisKelamin}) {
    if (jenisKelamin == null || jenisKelamin.isEmpty) {
      genderError.value = 'Pilih Jenis Kelamin';
    } else {
      genderError.value = '';
    }
  }

  void validateDateOfBirth({required DateTime? tanggalLahir}) {
    if (tanggalLahir == null) {
      dateOfBirtherror.value = 'Pilih Tanggal Lahir';
    } else {
      final now = DateTime.now();
      final age = now.year - tanggalLahir.year;
      if (age < 2) {
        dateOfBirtherror.value = 'Umur Minimal 2 Tahun';
      } else {
        dateOfBirtherror.value = '';
      }
    }
  }

  void validatePhone({required String phone}) {
    if (!GetUtils.isPhoneNumber(phone)) {
      phoneError.value = 'Nomor Telepon Tidak Valid';
    } else {
      phoneError.value = '';
    }
  }

  void submitForm() {
    validateName(name: name.value);
    validateGender(jenisKelamin: gender.value);
    validateDateOfBirth(tanggalLahir: dateOfBirth.value);
    validatePhone(phone: phone.value);

    if (nameError.value.isEmpty &&
        genderError.value.isEmpty &&
        dateOfBirtherror.value.isEmpty &&
        phoneError.value.isEmpty) {
      Get.to(
        () => ResultsScreenView(
          name: name.value,
          gender: gender.value,
          dateOfBirth: dateOfBirth.value!,
          phone: phone.value,
        ),
      );
    } else {}
  }

  @override
  void onInit() {
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }
}
