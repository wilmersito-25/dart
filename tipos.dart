import 'dart:io';

// metodo del inicio de la aplicacion
void main() {
  mostrarMenu();
}

void mostrarMenu() {
  int opcion = -1;

  while (opcion != 0) {
    print("================");
    print("Menu Principal");
    print("================");
    print("1 => Tipos de datos");
    print("2 => Ejemplo de tipo de datos");
    print("3 => listas");
    print("0 => Salir");
    stdout.write("Seleccione una opción: ");

    opcion = int.parse(stdin.readLineSync().toString());

    switch (opcion) {
      case 1:
        tiposDato();
        break;
      case 2:
      ejemploTiposDato();
        break;
      
      case 3:
        print("");
        break;

      case 0:
        print("Saliendo del programa...");
        break;

      default:
        print("Opción no válida");
    }
  }
}

void tiposDato() {
  print("Trabajando con los tipos de dato");

  String nombreAlumno; // Declaración explícita

  print("Registro de notas");
  print("********************");

  stdout.write("Ingrese el nombre del alumno: ");
  nombreAlumno = stdin.readLineSync().toString();

  stdout.write("Ingrese el promedio general: ");
  var promedioGeneral = double.parse(
    stdin.readLineSync().toString(),
  ); // Declaración implícita

  print("-----------");
  print("Alumno: " + nombreAlumno);
  print("Promedio: " + promedioGeneral.toString());
}

void ejemploTiposDato() {
  print("Registro de notas");
  print("*******");

  String nombreAlumno, condicionDelAlumno;
  double evaluacion1, evaluacion2, examenParcial, examenFinal, promedioFinal;

  print("Ingreso de datos");
  print("---------");

  escribirEnConsola("Ingrese el nombre del alumno: ");
  nombreAlumno = leerDatoDeConsola();

  escribirEnConsola("Ingrese la nota de la evaluación 1: ");
  evaluacion1 = double.parse(leerDatoDeConsola());

  escribirEnConsola("Ingrese la nota de la evaluación 2: ");
  evaluacion2 = double.parse(leerDatoDeConsola());

  escribirEnConsola("Ingrese la nota del examen parcial: ");
  examenParcial = double.parse(leerDatoDeConsola());

  escribirEnConsola("Ingrese la nota del examen final: ");
  examenFinal = double.parse(leerDatoDeConsola());

  promedioFinal = (evaluacion1 + evaluacion2 + examenParcial + examenFinal) / 4;
  if (promedioFinal < 13) {
    condicionDelAlumno = "Requiere reforzamiento";
  } else if (promedioFinal < 16) {
    condicionDelAlumno = "regular";
  } else if (promedioFinal < 18) {
    condicionDelAlumno = "Bueno";
  } else {
    condicionDelAlumno = "Excelente";
  }


print("nombre del alumno: $nombreAlumno");
print("Evaluación 1: $evaluacion1");
print("Evaluación 2: $evaluacion2");
print("Examen Parcial: $examenParcial");
print("Examen Final: $examenFinal");
print("-----------");
print("Promedio Final: $promedioFinal");
print("-----------");
print("Condición del Alumno: $condicionDelAlumno");

}

void escribirEnConsola(String mensaje) {
  stdout.write(mensaje);
}

String leerDatoDeConsola() {
  String datoIngresado = stdin.readLineSync().toString();
  return datoIngresado;
}

//void listas() {
  //print("Trabajando con listas");
  //print("********************");
//}