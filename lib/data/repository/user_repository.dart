import '../../core/dio_client.dart';
import '../../core/api_constants.dart';
import '../models/user_model.dart';

class UserRepository {
  final DioClient dioClient;

  UserRepository(this.dioClient);

  Future<List<UserModel>> fetchUsers() async {
    final response = await dioClient.get(ApiConstants.users);

    final data = response.data as List;
    return data.map((e) => UserModel.fromJson(e)).toList();
  }
}
