import 'package:flutter/material.dart';

class MedicalHistoryApp extends StatefulWidget {
  const MedicalHistoryApp({super.key});
  @override
  State<MedicalHistoryApp> createState() => _MedicalHistoryState();
}

class _MedicalHistoryState extends State<MedicalHistoryApp> {
  final _formKey = GlobalKey<FormState>();
  String? _blood, _smoke, _checkup, _allergy;
  final Map<String, bool> _cond = {
    'Diabetes': false,
    'Asthma': false,
    'Heart Disease': false,
  };

  void _save() {
    if (_formKey.currentState!.validate() &&
        _blood != null &&
        _smoke != null &&
        _checkup != null &&
        _allergy != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Center(
            child: Text(
              'Saved Successfully!',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ),
          backgroundColor: Colors.lightBlue,
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Center(
            child: Text(
              'Please fill all options',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Center(
          child: Text(
            'Medical History Form',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 22,
            ),
          ),
        ),
        backgroundColor: Colors.lightBlue,
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(17),
          children: [
            // 1. Personal Info
            TextFormField(
              decoration: const InputDecoration(
                labelText: 'First Name',
                labelStyle: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              validator: (v) =>
                  (v == null || v.trim().isEmpty || v[0] != v[0].toUpperCase())
                  ? 'Start with Capital'
                  : null,
            ),
            TextFormField(
              decoration: const InputDecoration(
                labelText: 'Last Name',
                labelStyle: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              validator: (v) => v!.trim().isEmpty ? 'Required' : null,
            ),
            TextFormField(
              decoration: const InputDecoration(
                labelText: 'Email',
                labelStyle: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              validator: (v) =>
                  !RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(v!)
                  ? 'Invalid Email'
                  : null,
            ),
            TextFormField(
              decoration: const InputDecoration(
                labelText: 'Password',
                labelStyle: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              obscureText: true,
              validator: (v) => v!.length < 8 ? 'Min 8 characters' : null,
            ),

            // 2. Questions
            const Text(
              '\n1. Blood Type',
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            DropdownButtonFormField<String>(
              items: [
                'A+',
                'B+',
                'O+',
              ].map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
              onChanged: (v) => setState(() => _blood = v),
            ),

            const Text(
              '\n2. Smoking Status',
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            RadioGroup<String>(
              groupValue: _smoke,
              onChanged: (v) {
                if (v == null) return;
                setState(() => _smoke = v);
              },
              child: Column(
                children: ['Yes', 'No'].map(
                  (o) => RadioListTile<String>(
                    title: Text(o),
                    value: o,
                  ),
                ).toList(),
              ),
            ),

            const Text(
              '\n3. Conditions',
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            ..._cond.keys.map(
              (k) => CheckboxListTile(
                title: Text(k),
                value: _cond[k],
                onChanged: (v) => setState(() => _cond[k] = v!),
              ),
            ),

            const Text(
              '\n4. Allergies',
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            DropdownButtonFormField<String>(
              items: [
                'None',
                'Nuts',
                'Penicillin',
              ].map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
              onChanged: (v) => setState(() => _allergy = v),
            ),

            const Text(
              '\n5. Last Checkup',
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            RadioGroup<String>(
              groupValue: _checkup,
              onChanged: (v) {
                if (v == null) return;
                setState(() => _checkup = v);
              },
              child: Column(
                children: ['< 6 months', '> 6 months'].map(
                  (o) => RadioListTile<String>(
                    title: Text(o),
                    value: o,
                  ),
                ).toList(),
              ),
            ),

            const Text(
              '\nAnything else? (min 20)',
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            TextFormField(
              maxLines: 2,
              validator: (v) => v!.length < 20 ? 'Min 20 characters' : null,
            ),

            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _save,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.lightBlue,
                foregroundColor: Colors.white,
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
              child: const Text(
                'Submit',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
