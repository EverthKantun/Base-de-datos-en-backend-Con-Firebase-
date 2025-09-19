import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  Future<void> _guardaCitaDemo(BuildContext context) async {
    final citas = [
      {
        'paciente': 'Erick Estrella',
        'motivo': 'Revisión General',
        'fecha': '2025-09-30',
      },
      {
        'paciente': 'Juan Pérez',
        'motivo': 'Consulta de rutina',
        'fecha': '2025-10-01',
      },
      {
        'paciente': 'María López',
        'motivo': 'Dolor de cabeza',
        'fecha': '2025-10-02',
      },
      {
        'paciente': 'José Hernández',
        'motivo': 'Control de diabetes',
        'fecha': '2025-10-03',
      },
      {
        'paciente': 'Ana González',
        'motivo': 'Chequeo prenatal',
        'fecha': '2025-10-04',
      },
      {
        'paciente': 'Carlos Ramírez',
        'motivo': 'Dolor de espalda',
        'fecha': '2025-10-05',
      },
      {
        'paciente': 'Luisa Fernández',
        'motivo': 'Consulta pediátrica',
        'fecha': '2025-10-06',
      },
      {
        'paciente': 'Miguel Sánchez',
        'motivo': 'Revisión cardiológica',
        'fecha': '2025-10-07',
      },
      {
        'paciente': 'Carmen Torres',
        'motivo': 'Control de presión arterial',
        'fecha': '2025-10-08',
      },
      {
        'paciente': 'Pedro Cruz',
        'motivo': 'Revisión postoperatoria',
        'fecha': '2025-10-09',
      },
      {
        'paciente': 'Laura Jiménez',
        'motivo': 'Vacunación',
        'fecha': '2025-10-10',
      },
      {
        'paciente': 'Andrés Castillo',
        'motivo': 'Chequeo dental',
        'fecha': '2025-10-11',
      },
      {
        'paciente': 'Fernanda Morales',
        'motivo': 'Infección respiratoria',
        'fecha': '2025-10-12',
      },
      {
        'paciente': 'Ricardo Vargas',
        'motivo': 'Chequeo anual',
        'fecha': '2025-10-13',
      },
      {
        'paciente': 'Sofía Navarro',
        'motivo': 'Consulta dermatológica',
        'fecha': '2025-10-14',
      },
      {
        'paciente': 'Diego Ortega',
        'motivo': 'Dolor abdominal',
        'fecha': '2025-10-15',
      },
    ];

    for (var cita in citas) {
      await FirebaseFirestore.instance.collection('DocApp').add({
        ...cita,
        'creadoEn': FieldValue.serverTimestamp(),
      });
    }

    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('${citas.length} citas guardadas')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Demo Firebase')),
      body: Center(
        child: ElevatedButton(
          onPressed: () => _guardaCitaDemo(context),
          child: const Text('Guardar citas demo'),
        ),
      ),
    );
  }
}
