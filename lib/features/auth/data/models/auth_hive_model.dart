

import 'package:hive/hive.dart';
import 'package:lost_n_found/core/constants/hive_table_constant.dart';
import 'package:lost_n_found/features/auth/domain/entities/auth_entity.dart';
import 'package:lost_n_found/features/batch/domain/entities/batch_entity.dart';
import 'package:uuid/uuid.dart';

part 'auth_hive_model.g.dart';

@HiveType(typeId: HiveTableConstant.authTypeId)
class AuthHiveModel extends HiveObject {

  @HiveField(0)
  final String? authId;
  
  @HiveField(1)
  final String fullName;

  
  @HiveField(2)
  final String email;
  @HiveField(3)
  final String? phoneNumber
  @HiveField(4)
  final String? batchId;
  
  @HiveField(5)
  final String userName;

  
  @HiveField(6)
  final String? password;

  
  @HiveField(6)
  final String? profilePicure;

  AuthHiveModel({
    String? authId,
    required this.fullName,
    required this.email,
    this.phoneNumber,
    this.batchId,
    required this.userName,
    this.password,
    this.profilePicure,


  }):authId = authId??Uuid().v4();

  //To Entity
  factory AuthHiveModel.fromEntity(AuthEntity entity){
    return AuthHiveModel(
      authId: entity.authId,
      fullName: entity.fullName, 
      email: entity.email, 
      phoneNumber: entity.phoneNumber,
      batchId: entity.batchId,
      userName: entity.userName,
      password: entity.password,
      profilePicure: entity.profilePicure,
      );

  }
  AuthEntity toEnti

}