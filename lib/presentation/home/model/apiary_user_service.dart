import 'dart:convert';

import 'apiary_user_model.dart';

class ApiaryUserService {
  // Example of how to use the model
  static Map<String, Object> demonstrateModelUsage() {
    // Sample JSON string
    final json = {
      "status": true,
      "data": [
        {
          "id": 182,
          "first_name": "John Doe",
          "last_name": null,
          "address": "123 Main St",
          "latitude": "37.4219983",
          "longitude": "-122.084",
          "suburb": "San Francisco",
          "state": "California",
          "postcode": "94105",
          "country": "USA",
          "contact_number": "1234567890",
          "additional_notes": null,
          "status": "1",
          "role_ids": "[\"2\"]",
          "created_by": "55",
          "updated_by": null,
          "role_details": [
            {"id": 2, "role": "Colony Owner"},
            {"id": 3, "role": "Chem Applicator"},
            {"id": 4, "role": "Land Owner"},
          ],
          "apiary_role_array": ["2"],
        },
      ],
    };
    return json;
  }

  // Example filter methods
  static List<ApiaryUser> getActiveUsers(List<ApiaryUser> users) {
    return users.where((user) => user.isActive).toList();
  }

  static List<ApiaryUser> getUsersByRole(List<ApiaryUser> users, int roleId) {
    return users.where((user) => user.roleIdsAsInt.contains(roleId)).toList();
  }

  static List<ApiaryUser> getUsersByCountry(
    List<ApiaryUser> users,
    String country,
  ) {
    return users
        .where((user) => user.country?.toLowerCase() == country.toLowerCase())
        .toList();
  }

  // Example sorting methods
  static List<ApiaryUser> sortUsersByName(List<ApiaryUser> users) {
    final sortedUsers = List<ApiaryUser>.from(users);
    sortedUsers.sort((a, b) {
      final nameA = a.firstName ?? "Unknown";
      final nameB = b.firstName ?? "Unknown";
      return nameA.compareTo(nameB);
    });
    return sortedUsers;
  }

  static List<ApiaryUser> sortUsersByStatus(List<ApiaryUser> users) {
    final sortedUsers = List<ApiaryUser>.from(users);
    sortedUsers.sort((a, b) {
      final statusA = a.status ?? "0";
      final statusB = b.status ?? "0";
      return statusA.compareTo(statusB);
    });
    return sortedUsers;
  }

  // Additional utility methods for data validation and transformation
  static List<ApiaryUser> getUsersWithValidCoordinates(List<ApiaryUser> users) {
    return users
        .where(
          (user) =>
              user.getLatitudeDouble() != null &&
              user.getLongitudeDouble() != null,
        )
        .toList();
  }

  static List<ApiaryUser> getUsersByStatus(
    List<ApiaryUser> users,
    String status,
  ) {
    return users.where((user) => user.status == status).toList();
  }

  static Map<String, int> getUserCountByCountry(List<ApiaryUser> users) {
    final Map<String, int> countMap = {};
    for (var user in users) {
      final country = user.country ?? "Unknown";
      countMap[country] = (countMap[country] ?? 0) + 1;
    }
    return countMap;
  }

  static Map<String, int> getUserCountByStatus(List<ApiaryUser> users) {
    final Map<String, int> countMap = {};
    for (var user in users) {
      final status = user.safeStatus;
      countMap[status] = (countMap[status] ?? 0) + 1;
    }
    return countMap;
  }

  // Search users by name
  static List<ApiaryUser> searchUsersByName(
    List<ApiaryUser> users,
    String query,
  ) {
    final lowercaseQuery = query.toLowerCase();
    return users
        .where((user) => user.fullName.toLowerCase().contains(lowercaseQuery))
        .toList();
  }

  // Get users with complete information (no null critical fields)
  static List<ApiaryUser> getUsersWithCompleteInfo(List<ApiaryUser> users) {
    return users
        .where(
          (user) =>
              user.firstName != null &&
              user.address != null &&
              user.contactNumber != null,
        )
        .toList();
  }
}
