import 'dart:async';
import 'dart:convert';

import '../constants/api_constants.dart';
import '../services/api_client.dart';

/// Handles student API requests: dashboard, gigs, applications, work, passport, profile.
class StudentClient {
  static const Duration _timeout = Duration(seconds: 30);
  static const Duration _shortTimeout = Duration(seconds: 15);

  /// Decodes a JSON response body into a Map.
  static Map<String, dynamic> _decodeBody(String body) {
    if (body.isEmpty) return <String, dynamic>{};
    try {
      final decoded = jsonDecode(body);
      return decoded is Map<String, dynamic> ? decoded : <String, dynamic>{};
    } catch (_) {
      return <String, dynamic>{};
    }
  }

  /// Decodes a JSON response body into a List.
  static List<dynamic> _decodeList(String body) {
    if (body.isEmpty) return <dynamic>[];
    try {
      final decoded = jsonDecode(body);
      return decoded is List<dynamic> ? decoded : <dynamic>[];
    } catch (_) {
      return <dynamic>[];
    }
  }

  /// Extracts a readable error message from the response body.
  static String _errorMessage(Map<String, dynamic> body, int? status) {
    final detail = body['detail'] ?? body['message'] ?? body['error'];
    if (detail is String && detail.isNotEmpty) return detail;

    if (body.isNotEmpty) {
      final errors = <String>[];
      body.forEach((key, value) {
        if (key == 'detail' || key == 'message' || key == 'error') return;
        if (value is List) {
          for (final v in value) {
            errors.add('$key: ${v.toString()}');
          }
        } else if (value is String) {
          errors.add('$key: $value');
        }
      });
      if (errors.isNotEmpty) return errors.join('; ');
    }

    return 'Server error (${status ?? 0}). Please try again later.';
  }

  /// Fetches the full student dashboard (combined endpoint).
  static Future<Map<String, dynamic>> getDashboard() async {
    final url = Uri.parse(
      '${ApiConstants.baseUrl}${ApiConstants.studentDashboard}',
    );

    try {
      final response = await ApiClient.get(url, timeout: _timeout);
      final body = _decodeBody(response.data ?? '');

      if (response.statusCode == 200) return body;

      return {
        'error': _errorMessage(body, response.statusCode),
        'status': response.statusCode,
      };
    } on TimeoutException {
      return {'error': 'Server took too long to respond.', 'status': 408};
    } catch (e) {
      return {'error': 'Connection error: $e', 'status': 0};
    }
  }

  /// Fetches student profile data.
  static Future<Map<String, dynamic>> getProfile() async {
    final url = Uri.parse(
      '${ApiConstants.baseUrl}${ApiConstants.studentProfile}',
    );

    try {
      final response = await ApiClient.get(url, timeout: _timeout);
      final body = _decodeBody(response.data ?? '');

      if (response.statusCode == 200) return body;

      return {
        'error': _errorMessage(body, response.statusCode),
        'status': response.statusCode,
      };
    } on TimeoutException {
      return {'error': 'Server took too long to respond.', 'status': 408};
    } catch (e) {
      return {'error': 'Connection error: $e', 'status': 0};
    }
  }

  /// Updates the student profile.
  static Future<Map<String, dynamic>> updateProfile(
    Map<String, dynamic> data,
  ) async {
    final url = Uri.parse(
      '${ApiConstants.baseUrl}${ApiConstants.studentProfile}',
    );

    try {
      final response = await ApiClient.put(
        url,
        body: jsonEncode(data),
        timeout: _timeout,
      );

      final body = _decodeBody(response.data ?? '');

      if (response.statusCode == 200) return body;

      return {
        'error': _errorMessage(body, response.statusCode),
        'status': response.statusCode,
      };
    } on TimeoutException {
      return {'error': 'Server took too long to respond.', 'status': 408};
    } catch (e) {
      return {'error': 'Connection error: $e', 'status': 0};
    }
  }

  /// Fetches browsable gigs with optional filters.
  static Future<Map<String, dynamic>> browseGigs({
    String? search,
    String? category,
    int? maxBudget,
  }) async {
    final queryParams = <String, String>{};
    if (search != null && search.isNotEmpty) queryParams['search'] = search;
    if (category != null && category.isNotEmpty) {
      queryParams['category'] = category;
    }
    if (maxBudget != null) queryParams['max_budget'] = maxBudget.toString();

    final uri = Uri.parse('${ApiConstants.baseUrl}${ApiConstants.studentGigs}')
        .replace(queryParameters: queryParams.isEmpty ? null : queryParams);

    try {
      final response = await ApiClient.get(uri, timeout: _timeout);

      if (response.statusCode == 200) {
        return {'gigs': _decodeList(response.data ?? '')};
      }

      return {
        'error': _errorMessage(
          _decodeBody(response.data ?? ''),
          response.statusCode,
        ),
        'status': response.statusCode,
      };
    } on TimeoutException {
      return {'error': 'Server took too long to respond.', 'status': 408};
    } catch (e) {
      return {'error': 'Connection error: $e', 'status': 0};
    }
  }

  /// Applies for a gig.
  static Future<Map<String, dynamic>> applyForGig(
    int gigId, {
    String? coverMessage,
  }) async {
    final url = Uri.parse(
      '${ApiConstants.baseUrl}${ApiConstants.studentApplyGigById}$gigId/apply/',
    );

    try {
      final response = await ApiClient.post(
        url,
        body: jsonEncode({'cover_message': coverMessage ?? ''}),
        timeout: _timeout,
      );

      final body = _decodeBody(response.data ?? '');

      if (response.statusCode == 200 || response.statusCode == 201) {
        return body;
      }

      return {
        'error': _errorMessage(body, response.statusCode),
        'status': response.statusCode,
      };
    } on TimeoutException {
      return {'error': 'Server took too long to respond.', 'status': 408};
    } catch (e) {
      return {'error': 'Connection error: $e', 'status': 0};
    }
  }

  /// Withdraws a gig application.
  static Future<Map<String, dynamic>> withdrawApplication(
    int applicationId,
  ) async {
    final url = Uri.parse(
      '${ApiConstants.baseUrl}${ApiConstants.studentWithdrawApplication}$applicationId/withdraw/',
    );

    try {
      final response = await ApiClient.delete(url, timeout: _timeout);

      final body = _decodeBody(response.data ?? '');

      if (response.statusCode == 200) return body;

      return {
        'error': _errorMessage(body, response.statusCode),
        'status': response.statusCode,
      };
    } on TimeoutException {
      return {'error': 'Server took too long to respond.', 'status': 408};
    } catch (e) {
      return {'error': 'Connection error: $e', 'status': 0};
    }
  }

  /// Fetches student's work (applications + projects combined).
  static Future<Map<String, dynamic>> getWork() async {
    final url = Uri.parse('${ApiConstants.baseUrl}${ApiConstants.studentWork}');

    try {
      final response = await ApiClient.get(url, timeout: _timeout);
      final body = _decodeBody(response.data ?? '');

      if (response.statusCode == 200) return body;

      return {
        'error': _errorMessage(body, response.statusCode),
        'status': response.statusCode,
      };
    } on TimeoutException {
      return {'error': 'Server took too long to respond.', 'status': 408};
    } catch (e) {
      return {'error': 'Connection error: $e', 'status': 0};
    }
  }

  /// Fetches the career passport data.
  static Future<Map<String, dynamic>> getPassport() async {
    final url = Uri.parse(
      '${ApiConstants.baseUrl}${ApiConstants.studentPassport}',
    );

    try {
      final response = await ApiClient.get(url, timeout: _timeout);
      final body = _decodeBody(response.data ?? '');

      if (response.statusCode == 200) return body;

      return {
        'error': _errorMessage(body, response.statusCode),
        'status': response.statusCode,
      };
    } on TimeoutException {
      return {'error': 'Server took too long to respond.', 'status': 408};
    } catch (e) {
      return {'error': 'Connection error: $e', 'status': 0};
    }
  }

  // ---- Split work endpoints (parallel fetch) ----

  static Future<Map<String, dynamic>> getWorkApplications() async {
    final url = Uri.parse(
      '${ApiConstants.baseUrl}${ApiConstants.studentWorkApplications}',
    );

    try {
      final response = await ApiClient.get(url, timeout: _shortTimeout);
      if (response.statusCode == 200) return _decodeBody(response.data ?? '');

      return {
        'error': _errorMessage(
          _decodeBody(response.data ?? ''),
          response.statusCode,
        ),
        'status': response.statusCode,
      };
    } on TimeoutException {
      return {'error': 'Server took too long to respond.', 'status': 408};
    } catch (e) {
      return {'error': 'Connection error: $e', 'status': 0};
    }
  }

  static Future<Map<String, dynamic>> getWorkProjects() async {
    final url = Uri.parse(
      '${ApiConstants.baseUrl}${ApiConstants.studentWorkProjects}',
    );

    try {
      final response = await ApiClient.get(url, timeout: _shortTimeout);
      if (response.statusCode == 200) return _decodeBody(response.data ?? '');

      return {
        'error': _errorMessage(
          _decodeBody(response.data ?? ''),
          response.statusCode,
        ),
        'status': response.statusCode,
      };
    } on TimeoutException {
      return {'error': 'Server took too long to respond.', 'status': 408};
    } catch (e) {
      return {'error': 'Connection error: $e', 'status': 0};
    }
  }

  /// Submits work for a project (delivery link + note).
  static Future<Map<String, dynamic>> submitProjectWork(
    int projectId,
    Map<String, dynamic> data,
  ) async {
    final url = Uri.parse(
      '${ApiConstants.baseUrl}${ApiConstants.studentWorkSubmit}$projectId/submit/',
    );

    try {
      final response = await ApiClient.post(
        url,
        body: jsonEncode(data),
        timeout: _timeout,
      );

      final body = _decodeBody(response.data ?? '');

      if (response.statusCode == 200 || response.statusCode == 201) {
        return body;
      }

      return {
        'error': _errorMessage(body, response.statusCode),
        'status': response.statusCode,
      };
    } on TimeoutException {
      return {'error': 'Server took too long to respond.', 'status': 408};
    } catch (e) {
      return {'error': 'Connection error: $e', 'status': 0};
    }
  }

  /// Updates a project's status (Not Started / In Progress / Completed).
  static Future<Map<String, dynamic>> updateProjectStatus(
    int projectId,
    String status,
  ) async {
    final url = Uri.parse(
      '${ApiConstants.baseUrl}${ApiConstants.studentWorkUpdateStatus}$projectId/status/',
    );

    try {
      final response = await ApiClient.post(
        url,
        body: jsonEncode({'status': status}),
        timeout: _timeout,
      );

      final body = _decodeBody(response.data ?? '');

      if (response.statusCode == 200) {
        return body;
      }

      return {
        'error': _errorMessage(body, response.statusCode),
        'status': response.statusCode,
      };
    } on TimeoutException {
      return {'error': 'Server took too long to respond.', 'status': 408};
    } catch (e) {
      return {'error': 'Connection error: $e', 'status': 0};
    }
  }

  /// Fast parallel loader for work applications and projects.
  static Future<Map<String, dynamic>> loadWorkFast() async {
    final results = await Future.wait([
      getWorkApplications(),
      getWorkProjects(),
    ]);

    final any404 = results.any(
      (r) => r.containsKey('error') && r['status'] == 404,
    );

    if (any404) {
      return getWork();
    }

    return {
      'applications': results[0]['applications'] ?? [],
      'projects': results[1]['projects'] ?? [],
    };
  }
}
