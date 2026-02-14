import 'package:vegipak/app/model/user/user_model.dart';
import '../model/general/general_model.dart';
import '../model/user/area_model.dart';
import '../model/user/sign_in_model.dart';
import '../model/user/sign_up_model.dart';
import '../model/user/token.dart';

class UserService {
  Future<AuthModel?> signinUser({required SignInModel model}) async {
    await Future.delayed(const Duration(milliseconds: 400));
    return AuthModel(
      uId: 1,
      token: 'mock_token_abc123',
      firstName: 'Haseeb',
      lastName: 'Ahmed',
      email: model.email,
      phone: '03001234567',
      address: 'Model Town, Lahore',
      districtAreaId: 1,
      status: 1,
    );
  }

  Future<AreaModel?> districtAreas() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return AreaModel(
      districtAreas: [
        DistrictAreas(id: 1, cityDistrictId: 1, name: 'Model Town'),
        DistrictAreas(id: 2, cityDistrictId: 1, name: 'Gulberg'),
        DistrictAreas(id: 3, cityDistrictId: 1, name: 'DHA Phase 5'),
        DistrictAreas(id: 4, cityDistrictId: 1, name: 'Johar Town'),
        DistrictAreas(id: 5, cityDistrictId: 1, name: 'Bahria Town'),
        DistrictAreas(id: 6, cityDistrictId: 1, name: 'Garden Town'),
        DistrictAreas(id: 7, cityDistrictId: 1, name: 'Township'),
        DistrictAreas(id: 8, cityDistrictId: 1, name: 'Iqbal Town'),
      ],
    );
  }

  Future<SignUpAuthModel?> createAccount({required SignUpModel model}) async {
    await Future.delayed(const Duration(milliseconds: 400));
    return SignUpAuthModel(userEmail: model.email);
  }

  Future<AuthModel?> verifySignUpOTP({required VerifyOTPModel model}) async {
    await Future.delayed(const Duration(milliseconds: 400));
    return AuthModel(
      uId: 1,
      token: 'mock_token_abc123',
      firstName: 'Haseeb',
      lastName: 'Ahmed',
      email: model.email,
      phone: '03001234567',
      address: 'Model Town, Lahore',
      districtAreaId: 1,
      status: 1,
    );
  }

  Future<dynamic> forgotPassword(dynamic data) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return {'status': 'Success', 'message': 'OTP sent to your email'};
  }

  Future<dynamic> verifyForgetPasswordOTP({
    required VerifyOTPModel model,
  }) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return {'status': 'Success', 'message': 'OTP verified'};
  }

  Future<AuthModel?> upateMyProfile({
    required int authId,
    required UserModel model,
  }) async {
    await Future.delayed(const Duration(milliseconds: 400));
    return AuthModel(
      uId: authId,
      token: 'mock_token_abc123',
      firstName: model.firstName,
      lastName: model.lastName,
      email: model.email,
      phone: model.phone,
      address: model.address,
      districtAreaId: model.districtAreaId,
      status: 1,
    );
  }

  Future<General?> generalSetting() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return General(
      generalSetting: [
        GeneralModel(id: 1, key: 'phone', value: '03001234567'),
        GeneralModel(id: 2, key: 'email', value: 'info@vegipak.com'),
      ],
    );
  }

  Future<dynamic> updatePasswordNew({
    required UpdatePasswordModel model,
  }) async {
    await Future.delayed(const Duration(milliseconds: 400));
    return {'status': 200, 'message': 'Password updated successfully'};
  }
}
