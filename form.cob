IDENTIFICATION DIVISION.
       PROGRAM-ID. FormularioSimple.
       AUTHOR. Ricardo.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01  WS-DATOS-USUARIO.
           05 WS-NOMBRE     PIC X(30).
           05 WS-APELLIDO   PIC X(30).
           05 WS-EDAD       PIC 9(03).
       
       01  WS-MENSAJE-SALIDA.
           05 FILLER        PIC X(10) VALUE "Hola, ".
           05 WS-OUT-NOMBRE PIC X(30).
           05 FILLER        PIC X(01) VALUE " ".
           05 WS-OUT-EDAD   PIC ZZ9.
           05 FILLER        PIC X(07) VALUE " años.".

       PROCEDURE DIVISION.
       000-INICIO.
           DISPLAY "=============================="
           DISPLAY "      REGISTRO DE USUARIO     "
           DISPLAY "=============================="
           
           DISPLAY "Ingrese Nombre: " WITH NO ADVANCING
           ACCEPT WS-NOMBRE
           
           DISPLAY "Ingrese Apellido: " WITH NO ADVANCING
           ACCEPT WS-APELLIDO
           
           DISPLAY "Ingrese Edad: " WITH NO ADVANCING
           ACCEPT WS-EDAD
           
           DISPLAY "------------------------------"
           
           MOVE WS-NOMBRE TO WS-OUT-NOMBRE
           MOVE WS-EDAD   TO WS-OUT-EDAD
           
           DISPLAY WS-MENSAJE-SALIDA
           DISPLAY "Registro completado con éxito."
           DISPLAY "=============================="
           
           STOP RUN.
           