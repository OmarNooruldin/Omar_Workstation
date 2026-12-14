class ConnectionString{

  static const String baseUrl='https://kvnmsl2l-44320.uks1.devtunnels.ms/api';

  static const String Appointments='$baseUrl/Appointments';

  static const Departments='$baseUrl/Departments';

  static const Doctors='$baseUrl/Doctors';

  static const Account='$baseUrl/Account';

  static const String Login ='$Account/Login';

  static String AppointmentById(int Id)
  {
    return '$Appointments/${Id}';
  }
}