import 'package:flutter/material.dart';
import 'package:myproject/MyApp/Data/AppointmentModel.dart';
import 'package:myproject/MyApp/Services/AppointmentsService.dart';
import 'package:myproject/OmarHos/Screen/Appdrawer.dart';

class AppointmentScreen extends StatefulWidget {
  final AppointmentService appointmentService;

  AppointmentScreen({
    super.key,
    AppointmentService? appointmentService,
  }) : appointmentService = appointmentService ?? AppointmentService();

  @override
  State<AppointmentScreen> createState() => _AppointmentScreenState();
}

class _AppointmentScreenState extends State<AppointmentScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _StatusController = TextEditingController();

  final List<String> _ReasonForVisit = [
    'General Medicine',
    'Cardiology',
    'Dental',
    'Orthopedics',
  ];

  String _selectedReasonForVisit = 'General Medicine';
  DateTime _selectedDateTime = DateTime.now().add(const Duration(days: 1));
  List<AppointmentModel> _appointments = [];
  bool _isSubmitting = false;
  bool _isLoadingList = false;

  @override
  void initState() {
    super.initState();
    _loadAppointments();
  }

  Future<void> _loadAppointments() async {
    setState(() => _isLoadingList = true);
    try {
      final items = await widget.appointmentService.fetchAppointments();
      if (mounted) {
        setState(() => _appointments = items.cast<AppointmentModel>());
      }
    } catch (_) {
      // Keep UI usable even if initial fetch fails before API starts
    } finally {
      if (mounted) setState(() => _isLoadingList = false);
    }
  }

  Future<void> _pickDateTime() async {
    final date = await showDatePicker(
      context: context,
      initialDate: _selectedDateTime,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (date == null || !mounted) return;

    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(_selectedDateTime),
    );
    if (time == null || !mounted) return;

    setState(() {
      _selectedDateTime = DateTime(
        date.year,
        date.month,
        date.day,
        time.hour,
        time.minute,
      );
    });
  }

  Future<void> _submitAppointment() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isSubmitting = true);
    try {
      final created = await widget.appointmentService.bookAppointment(
        patientName: _nameController.text,
        ReasonForVisit: _selectedReasonForVisit,
        AppointmentDate: _selectedDateTime,
        Status: _StatusController.text,
      );

      if (!mounted) return;

      setState(() {
        _appointments.add(created as AppointmentModel);
        _nameController.clear();
        _StatusController.clear();
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Appointment booked successfully')),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: $e')),
      );
    } finally {
      if (mounted) setState(() => _isSubmitting = false);
    }
  }

  String _formatDateTime(DateTime dt) {
    final month = dt.month.toString().padLeft(2, '0');
    final day = dt.day.toString().padLeft(2, '0');
    final hour = dt.hour.toString().padLeft(2, '0');
    final minute = dt.minute.toString().padLeft(2, '0');
    return '${dt.year}-$month-$day $hour:$minute';
  }

  @override
  void dispose() {
    _nameController.dispose();
    _StatusController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          title: const Text('Book Appointment'),
        backgroundColor: Colors.blue,
      ),
      drawer: const Appdrawer(),
      backgroundColor: Colors.blueGrey[200],
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  TextFormField(
                    controller: _nameController,
                    decoration: const InputDecoration(
                      labelText: 'Full Name',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.person),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Please enter a name';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 14),
                  DropdownButtonFormField<String>(
                    value: _selectedReasonForVisit,
                    decoration: const InputDecoration(
                      labelText: 'Reason For Visit',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.medical_services),
                    ),
                    items: _ReasonForVisit
                        .map(
                          (dept) => DropdownMenuItem(
                        value: dept,
                        child: Text(dept),
                      ),
                    )
                        .toList(),
                    onChanged: (value) {
                      if (value != null) {
                        setState(() => _selectedReasonForVisit = value);
                      }
                    },
                  ),
                  const SizedBox(height: 14),
                  ListTile(
                    shape: RoundedRectangleBorder(
                      side: const BorderSide(color: Colors.grey),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    leading: const Icon(Icons.calendar_today),
                    title: const Text('Date & Time'),
                    subtitle: Text(_formatDateTime(_selectedDateTime)),
                    trailing: const Icon(Icons.edit_calendar),
                    onTap: _pickDateTime,
                  ),
                  const SizedBox(height: 14),
                  TextFormField(
                    controller: _StatusController,
                    maxLines: 2,
                    decoration: const InputDecoration(
                      labelText: 'Status (Optional)',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.note),
                    ),
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: _isSubmitting ? null : _submitAppointment,
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    child: _isSubmitting
                        ? const SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                        : const Text('Confirm Appointment'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 28),
            const Text(
              'Scheduled Appointments',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            if (_isLoadingList)
              const Center(child: CircularProgressIndicator())
            else if (_appointments.isEmpty)
              const Text('No appointments scheduled yet.')
            else
              ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: _appointments.length,
                separatorBuilder: (_, __) => const Divider(),
                itemBuilder: (context, index) {
                  final appt = _appointments[index];
                  return ListTile(
                    leading: const Icon(Icons.event_available),
                    title: Text('${appt.patientName} • ${appt.ReasonForVisit}'),
                    subtitle: Text(
                      '${_formatDateTime(appt.AppointmentDate)}'
                          '${appt.Status.isNotEmpty ? '\n${appt.Status}' : ''}',
                    ),
                    isThreeLine: appt.Status.isNotEmpty,
                  );
                },
              ),
          ],
        ),
      ),
    );
  }
}