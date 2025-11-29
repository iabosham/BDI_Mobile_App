import '../../../../core/network/api_client.dart';
import '../models/app_info_model.dart';

abstract class AppRemoteDataSource {
  Future<AppInfoModel> getAppInfo();
}

class AppRemoteDataSourceImpl implements AppRemoteDataSource {
  final ApiClient apiClient;

  AppRemoteDataSourceImpl(this.apiClient);

  @override
  Future<AppInfoModel> getAppInfo() async {
    final response = await apiClient.get<Map<String, dynamic>>('/app/info');
    return AppInfoModel.fromJson(response.data!);
  }
}