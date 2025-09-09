// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'repo_detail_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class RepositoryDetailModelAdapter extends TypeAdapter<RepositoryDetailModel> {
  @override
  final int typeId = 1;

  @override
  RepositoryDetailModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return RepositoryDetailModel(
      name: fields[0] as String,
      fullName: fields[1] as String,
      description: fields[2] as String,
      updatedAt: fields[3] as String,
      stargazersCount: fields[4] as int,
      forks: fields[5] as int,
      owner: fields[6] as Owner,
    );
  }

  @override
  void write(BinaryWriter writer, RepositoryDetailModel obj) {
    writer
      ..writeByte(7)
      ..writeByte(0)
      ..write(obj.name)
      ..writeByte(1)
      ..write(obj.fullName)
      ..writeByte(2)
      ..write(obj.description)
      ..writeByte(3)
      ..write(obj.updatedAt)
      ..writeByte(4)
      ..write(obj.stargazersCount)
      ..writeByte(5)
      ..write(obj.forks)
      ..writeByte(6)
      ..write(obj.owner);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is RepositoryDetailModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class OwnerAdapter extends TypeAdapter<Owner> {
  @override
  final int typeId = 2;

  @override
  Owner read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Owner(
      login: fields[0] as String,
      avatarUrl: fields[1] as String,
      githubUrl: fields[2] as String,
    );
  }

  @override
  void write(BinaryWriter writer, Owner obj) {
    writer
      ..writeByte(3)
      ..writeByte(0)
      ..write(obj.login)
      ..writeByte(1)
      ..write(obj.avatarUrl)
      ..writeByte(2)
      ..write(obj.githubUrl);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is OwnerAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
