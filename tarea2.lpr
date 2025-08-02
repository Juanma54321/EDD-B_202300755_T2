
Program tarea2;
uses
  SysUtils;

//
//definiendo las clases
//
Type
  //estructura del estudiante
  TEstudiante = Record
    carnet: String;
    nombre: String;
    edad: String;
    direccion: String;
    carrera: String;
    curso: String;
    Estado: String;
  End;

//estructura de un nodo
type
  PNodo = ^TNodo;
  TNodo = Record
    Dato: TEstudiante;
    siguiente: PNodo;
  End;

//
//declaramos variables globales para la creacion de lista
//y otras variables que nos ayudaran para el menu y los metodos
//
var
  Cabeza: PNodo;
  Opc: Char;
  EstudianteNuevo: TEstudiante;
  CarnetBuscar: string;

//
//metodos
//

//mostrar menu
procedure MostrarMenu;
begin
  Writeln('---- Menu Principal ----');
  WriteLn('1. Agregar estudiante');
  Writeln('2. Listar estudiantes');
  Writeln('3. Actualizar estudiante');
  WriteLn('4. Eliminar estudiante');
  WriteLn('5. Salir');
  Writeln('--------------------');
  Write('Escriba una opcion: ');
end;
//solicitar datos para registrar a un estudiante
procedure SolicitarDatos(var estudiante: TEstudiante);
begin
  Write('Ingrese el carnet: '); Readln(estudiante.carnet);
  Write('Ingrese el nombre: '); ReadLn(estudiante.nombre);
  Write('Ingrese la edad: '); ReadLn(estudiante.edad);
  Write('Ingrese la direccion del estudiante: '); ReadLn(estudiante.direccion);
  Write('Ingrese la carrera del estudiante: '); ReadLn(estudiante.carrera);
  Write('Ingrese el curso del estudiante: '); ReadLn(estudiante.curso);
  Write('Ingrese el estado del estudiante: '); ReadLn(estudiante.Estado);
end;
//agregar estudiante
procedure Add(const estudiante:TEstudiante);
var
  NuevoNodo: PNodo;
begin
  New(NuevoNodo);

  if NuevoNodo = nil then
    begin
      WriteLn('Error al cargar el estudiante en la memoria')
    end;

  NuevoNodo^.Dato := estudiante;
  NuevoNodo^.siguiente := Cabeza;
  Cabeza := NuevoNodo;
end;
//mostrar estudiantes
procedure Mostrar;
var
  actual:PNodo;
begin
  if Cabeza = nil then
    begin
      WriteLn('No hay ningun estudiante registrado');
      Exit;
    end;
  WriteLn('------listado de estudiantes');
  actual := Cabeza;

  while actual <> nil do
  begin
    WriteLn('Carnet: ',actual^.Dato.carnet);
    WriteLn('Nombre: ', actual^.Dato.nombre);
    WriteLn('Edad: ',actual^.Dato.edad);
    WriteLn('Direccion: ',actual^.Dato.direccion);
    WriteLn('Carrera: ',actual^.Dato.carrera);
    WriteLn('Curso: ',actual^.Dato.curso);
    WriteLn('Estado: ',actual^.Dato.Estado);
    WriteLn('--------------------');
    actual := actual^.siguiente;
  end;
end;
//buscar estudiante
function Buscar(const carnet: String): PNodo;
var
  actual: PNodo;
begin
  actual := cabeza;
  Result := nil;

  while actual <> nil do
  begin
    if actual^.Dato.carnet = carnet then
      begin
        Result := actual;
        Exit;
      end;
      actual := actual^.siguiente;
  end;
end;
//actualizar datos
procedure Actualizar(const carnet:String; const estudiante:TEstudiante);
var
  NodoActualizado: PNodo;
begin
  NodoActualizado := Buscar(carnet);

  if NodoActualizado <> nil then
  begin
    NodoActualizado^.Dato := estudiante;
    WriteLn('Estudiante con carnet: ',carnet,' actualizado correctamente');
  end
  else
  begin
    WriteLn('estudiante con carnet: ',carnet,' no encontrado');
  end;
end;
//eliminar
procedure Eliminar(const carnet:String);
var
  actual, anterior: PNodo;
begin
  if cabeza = nil then
  begin
    WriteLn('La lista esta vacia');
    Exit;
  end;

  if cabeza^.Dato.carnet = carnet then
  begin
    actual := cabeza;
    cabeza:= cabeza^.siguiente;
    Dispose(actual);
    WriteLn('Estudiante con carnet: ',carnet,' eliminado correctamente');
    Exit;
  end;

  anterior := cabeza;
  actual := cabeza^.siguiente;

  while actual <> nil do
  begin
    if actual^.Dato.carnet = carnet then
    begin
      anterior^.siguiente := actual^.siguiente;
      Dispose(actual);
      WriteLn('Estudiante con carnet: ',carnet,' eliminado correctamente');
      Exit;
    end;
    anterior := actual;
    actual := actual^.siguiente;
  end;
  WriteLn('Estudiante con carnet: ',carnet,' no encontrado');
end;
//liberar memoria
procedure LimpiarMemoria;
var
  actual: PNodo;
begin
  while cabeza <> nil do
  begin
    actual := cabeza;
    cabeza := cabeza^.siguiente;
    Dispose(actual);
  end;
  WriteLn('Memoria limpiada');
end;

//
//-----PROGRAMA PRINCIPAL-----
//
Begin
  cabeza := nil;
  Opc := #0;
  EstudianteNuevo.carnet:= '';
  EstudianteNuevo.nombre:='';
  EstudianteNuevo.edad:= '';
  CarnetBuscar := '';

  repeat
    MostrarMenu;
    ReadLn(Opc);
    WriteLn;

    case Opc of
      '1':
        begin
          writeLn('---- AGREGAR ESTUDIANTE -----');
          SolicitarDatos(EstudianteNuevo);
          Add(EstudianteNuevo);
          WriteLn('Estudiante agregado con exito');
        end;
      '2':
        begin
          writeLn('---- LISTAR ESTUDIANTES -----');
          Mostrar;
        end;
      '3':
        begin
          writeLn('---- ACTUALIZAR ESTUDIANTE -----');
          Write('Ingrese el carnet del estudiante que desea actualizar: '); ReadLn(CarnetBuscar);
          WriteLn('Ingrese los datos nuevos:');
          SolicitarDatos(EstudianteNuevo);
          Actualizar(CarnetBuscar,EstudianteNuevo);
        end;
      '4':
        begin
          writeLn('---- ELIMINAR ESTUDIANTE -----');
          write('Ingrese el carnet del estudiante a eliminar: '); ReadLn(CarnetBuscar);
          Eliminar(CarnetBuscar);
        end;
      '5':
        Writeln('Saliendo del programa...');
      else
        Writeln('Opcion invalida, por favor intente de nuevo.');
    end;

    WriteLn;
  until Opc = '5';

  //limpiamos la memoria
  LimpiarMemoria;
End.

