import 'package:flutter/material.dart';
import 'api_service.dart';

class Formulario extends StatefulWidget {
  const Formulario({super.key});

  @override
  State<Formulario> createState() => _FormularioState();
}

class _FormularioState extends State<Formulario> {
  // Esto me permite declarar un id para el form
  final idForm = GlobalKey<FormState>();
  // Inicializamos las variables
  final age = TextEditingController();
  final sysBP = TextEditingController();
  final totChol = TextEditingController();
  final indiceMasa = TextEditingController();
  // Esto es para los dropdown
  int? generoSeleccion;
  int? fumadorSeleccion;
  int? diabetesSeleccion;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Predecir enfermedad'),
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: idForm,
            child: Column(
              children: [
                Text(
                  'Ingrese sus datos para ver la predicción',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 20),
                TextFormField(
                  // Codigo de este text
                  controller: age,
                  // Con esto hago que me salga el teclado de solo numeros
                  keyboardType: TextInputType.number,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'El campo es requerido';
                    }
                    // Convertimos el texto en numero para ver si es valido
                    final edad = int.tryParse(value);
                    if (edad == null) {
                      return 'Número invalido';
                    }
                    if (edad <= 0 || edad > 80) {
                      return 'La edad no puede ser 0 o menor, ni mayor a 80';
                    }
                    return null;
                  },
                  decoration: InputDecoration(
                    hintText: 'Ejemplo: 35',
                    labelText: 'Edad',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                SizedBox(height: 15),
                DropdownButtonFormField(
                  isExpanded: false,
                  decoration: InputDecoration(
                    labelText: 'Género',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  items: [
                    DropdownMenuItem(child: Text('Hombre'), value: 1),
                    DropdownMenuItem(child: Text('Mujer'), value: 0),
                  ],
                  // Cambiamos el valor de la variable segun lo que eliga el usuario
                  onChanged: (value) => setState(() {
                    generoSeleccion = value;
                  }),
                  validator: (value) {
                    if (value == null) {
                      return 'El campo es requerido';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 15),
                TextFormField(
                  controller: sysBP,
                  keyboardType: TextInputType.number,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'El campo es requerido';
                    }
                    // Convertimos el texto en numero para ver si es valido
                    final presion = double.tryParse(value);
                    if (presion == null) {
                      return 'Número invalido';
                    }
                    // Se ocuparon estos valores porque son los minimos y maximos en la bdd, y con esto evitamos datos anómalos
                    if (presion < 80) {
                      return 'La presión no puede ser menor a 80 mmHg';
                    }
                    if (presion > 295) {
                      return 'La presión no puede ser mayor a 295 mmHg';
                    }
                    return null;
                  },
                  decoration: InputDecoration(
                    hintText: 'Ejemplo: 100.89',
                    labelText: 'Presión sistólica (mmHg)',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                SizedBox(height: 15),
                TextFormField(
                  controller: totChol,
                  keyboardType: TextInputType.number,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'El campo es requerido';
                    }
                    // Convertimos el texto en numero para ver si es valido
                    final col = int.tryParse(value);
                    if (col == null) {
                      return 'Número invalido';
                    }
                    // Se ocuparon estos valores porque son los minimos y maximos en la bdd, y con esto evitamos datos anómalos
                    if (col < 100) {
                      return 'El colesterol total no puede ser menor a 100 mg/dL';
                    }
                    if (col > 700) {
                      return 'El colesterol total no puede ser mayor a 700 mg/dL';
                    }
                    return null;
                  },
                  decoration: InputDecoration(
                    hintText: 'Ejemplo: 150',
                    labelText: 'Colesterol total (mg/dL) ',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                SizedBox(height: 15),
                DropdownButtonFormField(
                  decoration: InputDecoration(
                    labelText: 'Fumador',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  items: [
                    DropdownMenuItem(child: Text('Si'), value: 1),
                    DropdownMenuItem(child: Text('No'), value: 0),
                  ],
                  onChanged: (value) => setState(() {
                    fumadorSeleccion = value;
                  }),
                  validator: (value) {
                    if (value == null) {
                      return 'El campo es requerido';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 15),
                DropdownButtonFormField(
                  decoration: InputDecoration(
                    labelText: 'Diabetes',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  items: [
                    DropdownMenuItem(child: Text('Si'), value: 1),
                    DropdownMenuItem(child: Text('No'), value: 0),
                  ],
                  onChanged: (value) => setState(() {
                    diabetesSeleccion = value;
                  }),
                  validator: (value) {
                    if (value == null) {
                      return 'El campo es requerido';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 15),
                TextFormField(
                  controller: indiceMasa,
                  keyboardType: TextInputType.number,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'El campo es requerido';
                    }
                    // Convertimos el texto en numero para ver si es valido
                    final bmi = double.tryParse(value);
                    if (bmi == null) {
                      return 'Número invalido';
                    }
                    // Se ocuparon estos valores porque son los minimos y maximos en la bdd, y con esto evitamos datos anómalos
                    if (bmi < 15) {
                      return 'El BMI no puede ser menor a 15';
                    }
                    if (bmi > 60) {
                      return 'El BMI no puede ser mayor a 60';
                    }
                    return null;
                  },
                  decoration: InputDecoration(
                    hintText: 'Ejemplo: 21.3',
                    labelText: 'Índice de masa corporal (BMI)',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                SizedBox(height: 15),
                Row(
                  children: [
                    Expanded(
                      child: TextButton(
                        onPressed: predecirDatos,
                        child: Text('Predecir'),
                        style: TextButton.styleFrom(
                          backgroundColor: Colors.green,
                          foregroundColor: Colors.white,
                        ),
                      ),
                    ),
                    SizedBox(width: 15),
                    Expanded(
                      child: TextButton(
                        onPressed: () {
                          // Para borrar todo lo que estuviera escrito
                          idForm.currentState!.reset();
                          age.clear();
                          sysBP.clear();
                          totChol.clear();
                          indiceMasa.clear();
                        },
                        child: Text('Cancelar'),
                        style: TextButton.styleFrom(
                          backgroundColor: Colors.red,
                          foregroundColor: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 15),
                Row(
                  children: [
                    Expanded(
                      child: TextButton(
                        onPressed: () {
                          Navigator.pushNamed(context, '/modelo');
                        },
                        child: Text('Parámetros del modelo de predicción'),
                        style: TextButton.styleFrom(
                          backgroundColor: Colors.blue,
                          foregroundColor: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> predecirDatos() async {
    if (idForm.currentState!.validate()) {
      // recogemos todos los datos del form
      final datos = {
        "age": int.parse(age.text),
        "male": generoSeleccion,
        "sysBP": double.parse(sysBP.text),
        "totChol": int.parse(totChol.text),
        "currentSmoker": fumadorSeleccion,
        "diabetes": diabetesSeleccion,
        "BMI": double.parse(indiceMasa.text),
      };
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (_) => Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          backgroundColor: Colors.white,
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Padding(
              padding: const EdgeInsets.all(90),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: const [
                  CircularProgressIndicator(
                    valueColor: AlwaysStoppedAnimation<Color>(
                      Colors.blueAccent,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );

      try {
        final respuesta = await ApiService.predecir(datos);

        Navigator.pop(context);
        // Mostrar resultado
        showDialog(
          context: context,
          builder: (_) {
            final prediccion = respuesta["pred"];
            final probabilidad = respuesta["prob"];

            // Convertimos el valor de la predicción
            final resultadoTexto = prediccion == 1 ? "Sí" : "No";
            // Convertimos la probabilidad a porcentaje
            final probPorcentaje = (probabilidad * 100).toStringAsFixed(2);

            return AlertDialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              backgroundColor: Colors.white,
              title: Row(
                children: [
                  Text(
                    "Resultado de predicción",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    "¿Riesgo de enfermedad cardíaca en 10 años?",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    resultadoTexto,
                    style: TextStyle(
                      fontSize: 24,
                      color: prediccion == 1 ? Colors.red : Colors.green,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 15),
                  Text(
                    "Probabilidad estimada: $probPorcentaje%",
                    style: TextStyle(fontSize: 15, color: Colors.grey[700]),
                  ),
                ],
              ),
              actionsAlignment: MainAxisAlignment.center,
              actions: [
                TextButton.icon(
                  onPressed: () => Navigator.pop(context),
                  label: Text("Cerrar"),
                  style: TextButton.styleFrom(
                    foregroundColor: Colors.white,
                    backgroundColor: Colors.black87,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 10,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ],
            );
          },
        );
      } catch (e) {
        Navigator.pop(context);
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('$e')));
      }
    }
  }
}
