import 'dart:convert';

class ApiaryUserResponse {
  bool status;
  List<ApiaryUser> data;

  ApiaryUserResponse({
    required this.status,
    required this.data,
  });

  factory ApiaryUserResponse.fromJson(Map<String, dynamic> json) =>
      ApiaryUserResponse(
        status: json["status"],
        data: List<ApiaryUser>.from(
          json["data"].map((x) => ApiaryUser.fromJson(x)),
        ),
      );

  Map<String, dynamic> toJson() => {
    "status": status,
    "data": List<dynamic>.from(data.map((x) => x.toJson())),
  };
}

class ApiaryUser {
  int id;
  String? firstName;
  dynamic lastName;
  String? address;
  String? latitude;
  String? longitude;
  String? suburb;
  String? state;
  String? postcode;
  String? country;
  String? contactNumber;
  dynamic additionalNotes;
  String? status;
  String? roleIds;
  String? createdBy;
  dynamic updatedBy;
  List<RoleDetails> roleDetails;
  List<String> apiaryRoleArray;

  ApiaryUser({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.address,
    required this.latitude,
    required this.longitude,
    required this.suburb,
    required this.state,
    required this.postcode,
    required this.country,
    required this.contactNumber,
    required this.additionalNotes,
    required this.status,
    required this.roleIds,
    required this.createdBy,
    required this.updatedBy,
    required this.roleDetails,
    required this.apiaryRoleArray,
  });

  factory ApiaryUser.fromJson(Map<String, dynamic> json) => ApiaryUser(
    id: json["id"],
    firstName: json["first_name"]?.toString(),
    lastName: json["last_name"],
    address: json["address"]?.toString(),
    latitude: json["latitude"]?.toString(),
    longitude: json["longitude"]?.toString(),
    suburb: json["suburb"]?.toString(),
    state: json["state"]?.toString(),
    postcode: json["postcode"]?.toString(),
    country: json["country"]?.toString(),
    contactNumber: json["contact_number"]?.toString(),
    additionalNotes: json["additional_notes"],
    status: json["status"]?.toString(),
    roleIds: json["role_ids"]?.toString(),
    createdBy: json["created_by"]?.toString(),
    updatedBy: json["updated_by"],
    roleDetails: json["role_details"] == null
        ? []
        : List<RoleDetails>.from(
            json["role_details"].map((x) => RoleDetails.fromJson(x)),
          ),
    apiaryRoleArray: List<String>.from(
      json["apiary_role_array"].map((x) => x?.toString() ?? ""),
    ),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "first_name": firstName,
    "last_name": lastName,
    "address": address,
    "latitude": latitude,
    "longitude": longitude,
    "suburb": suburb,
    "state": state,
    "postcode": postcode,
    "country": country,
    "contact_number": contactNumber,
    "additional_notes": additionalNotes,
    "status": status,
    "role_ids": roleIds,
    "created_by": createdBy,
    "updated_by": updatedBy,
    "role_details": List<dynamic>.from(roleDetails.map((x) => x.toJson())),
    "apiary_role_array": List<dynamic>.from(apiaryRoleArray.map((x) => x)),
  };

  // Helper method to get full name with null safety
  String get fullName {
    if (firstName == null) return "Unknown";
    if (lastName != null && lastName.toString().isNotEmpty) {
      return '$firstName $lastName';
    }
    return firstName!;
  }

  // Helper method to get coordinates as double values with null safety
  double? getLatitudeDouble() {
    if (latitude == null ||
        latitude.toString().isEmpty ||
        latitude.toString().toLowerCase() == 'null')
      return null;
    return double.tryParse(latitude.toString());
  }

  double? getLongitudeDouble() {
    if (longitude == null ||
        longitude.toString().isEmpty ||
        longitude.toString().toLowerCase() == 'null')
      return null;
    return double.tryParse(longitude.toString());
  }

  // Helper method to check if user is active with null safety
  bool get isActive => status == '1';

  // Helper method to check if user is inactive with null safety
  bool get isInactive => status == '0';

  // Helper method to check if user is suspended with null safety
  bool get isSuspended => status == '2';

  // Helper method to get role IDs as integers with null safety
  List<int> get roleIdsAsInt {
    if (roleIds == null ||
        roleIds.toString().isEmpty ||
        roleIds.toString().toLowerCase() == 'null')
      return [];

    try {
      final roleIdsJson = json.decode(roleIds!);
      if (roleIdsJson is List) {
        return roleIdsJson.map((e) => int.parse(e.toString())).toList();
      } else if (roleIdsJson is String) {
        return [int.parse(roleIdsJson)];
      }
    } catch (e) {
      // If JSON parsing fails, try to parse as direct string
      try {
        return [int.parse(roleIds!)];
      } catch (e) {
        return [];
      }
    }
    return [];
  }

  // Helper method to get safe string values
  String get safeAddress => address ?? "Not specified";
  String get safeSuburb => suburb ?? "Not specified";
  String get safeState => state ?? "Not specified";
  String get safePostcode => postcode ?? "Not specified";
  String get safeCountry => country ?? "Not specified";
  String get safeContactNumber => contactNumber ?? "Not specified";
  String get safeStatus => status ?? "0";
}

class RoleDetails {
  int id;
  String role;

  RoleDetails({
    required this.id,
    required this.role,
  });

  factory RoleDetails.fromJson(Map<String, dynamic> json) => RoleDetails(
    id: json["id"],
    role: json["role"]?.toString() ?? "Unknown",
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "role": role,
  };
}
