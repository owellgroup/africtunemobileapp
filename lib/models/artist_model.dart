import 'user_model.dart';

class MemberDetails {
  final int id;
  final String firstName;
  final String surname;
  final String email;
  final String phoneNumber;
  final String? artistId;
  final String? ipiNumber;
  final String? pseudonym;
  final String? groupNameORStageName;
  final int? idNumber;
  final String? nationality;
  final String? occupation;
  final String? accountHolderName;
  final String? bankAccountNumber;
  final Map<String, dynamic>? status;
  final User? user;

  MemberDetails({
    required this.id,
    required this.firstName,
    required this.surname,
    required this.email,
    required this.phoneNumber,
    this.artistId,
    this.ipiNumber,
    this.pseudonym,
    this.groupNameORStageName,
    this.idNumber,
    this.nationality,
    this.occupation,
    this.accountHolderName,
    this.bankAccountNumber,
    this.status,
    this.user,
  });

  factory MemberDetails.fromJson(Map<String, dynamic> json) {
    return MemberDetails(
      id: json['id'] ?? 0,
      firstName: json['firstName'] ?? '',
      surname: json['surname'] ?? '',
      email: json['email'] ?? '',
      phoneNumber: json['phoneNumber'] ?? '',
      artistId: json['ArtistId'] ?? json['artistId'],
      ipiNumber: json['IPI_number'] ?? json['ipiNumber'] ?? json['ipi_number'],
      pseudonym: json['pseudonym'],
      groupNameORStageName: json['groupNameORStageName'],
      idNumber: json['idNumber'],
      nationality: json['nationality'],
      occupation: json['occupation'],
      accountHolderName: json['accountHolderName'],
      bankAccountNumber: json['bankAccountNumber'],
      status: json['status'],
      user: json['user'] != null ? User.fromJson(json['user']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'firstName': firstName,
      'surname': surname,
      'email': email,
      'phoneNumber': phoneNumber,
      'ArtistId': artistId,
      'IPI_number': ipiNumber,
      'pseudonym': pseudonym,
      'groupNameORStageName': groupNameORStageName,
      'idNumber': idNumber,
      'nationality': nationality,
      'occupation': occupation,
      'accountHolderName': accountHolderName,
      'bankAccountNumber': bankAccountNumber,
    };
  }
}

