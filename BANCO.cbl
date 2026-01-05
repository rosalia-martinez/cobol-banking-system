      ******************************************************************
      * Author: ROSALIA MARTINEZ HERNANDEZ
      * Date: 05/01/2026
      * Purpose: SISTEMA BANCARIO - PRACTICA
      * Tectonics: cobc
      ******************************************************************
       IDENTIFICATION DIVISION.
       PROGRAM-ID. SISTEMA-BANCARIO.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
      *--------------------------------------*
      * VARIABLES DE CONTROL
      *--------------------------------------*
       01 WS-OPCION          PIC 9(2)    VALUE ZEROS.
       01 WS-SALIR           PIC X       VALUE 'N'.
           88 WS-NO-SALIR    VALUE 'N'.
           88 WS-SI-SALIR    VALUE 'S'.

      *--------------------------------------*
      * DATOS CLIENTE
      *--------------------------------------*
       01 WS-CLIENTE.
           05 WS-ID          PIC 9(4)    VALUE ZEROS.
           05 WS-NOMBRE      PIC X(30)   VALUE SPACES.
           05 WS-DNI         PIC X(9)    VALUE SPACES.
           05 WS-SALDO       PIC 9(7)V99 VALUE ZEROS.

      *--------------------------------------*
      * BASE DE DATOS EN MEMORIA (10 clientes maximo)
      *--------------------------------------*
       01 WS-BASE-DATOS.
           05 WS-CLIENTES OCCURS 10 TIMES.
             10 WS-CLI-ID     PIC 9(4).
             10 WS-CLI-NOMBRE PIC X(30).
             10 WS-CLI-DNI    PIC X(9).
             10 WS-CLI-SALDO  PIC 9(7)V99.

       01 WS-TOTAL-CLIENTES  PIC 9(2)    VALUE ZEROS.
       01 WS-INDICE          PIC 9(2)    VALUE 0.
       01 WS-ENCONTRADO      PIC X       VALUE 'N'.
           88 WS-SI          VALUE 'S'.
           88 WS-NO          VALUE 'N'.
      *--------------------------------------*
      * VARIABLES PARA MOSTRAR EN PANTALLA
      *--------------------------------------*
       01 WS-PANTALLA.
           05 WS-SALDO-FORMATO   PIC ZZZ,ZZZ.99.
           05 WS-ID-FORMATO      PIC ZZZ9.

       PROCEDURE DIVISION.
       PROGRAMA-PRINCIPAL.
           PERFORM INICIALIZAR-SISTEMA.
           PERFORM UNTIL WS-SI-SALIR
               PERFORM MOSTRAR-MENU-PRINCIPAL
               PERFORM PROCESAR-OPCION
           END-PERFORM
           PERFORM FINALIZAR-SISTEMA
           STOP RUN.
      *--------------------------------------*
       INICIALIZAR-SISTEMA.
           DISPLAY "========================================"
           DISPLAY "=      SISTEMA BANCARIO - COBOL        ="
           DISPLAY "=  Version 1.0 - Por Rosalia Martinez  ="
           DISPLAY "========================================"
           DISPLAY " ".
      * PARA CARGAR UNA PRUEBA DE 3 CLIENTES
           PERFORM CARGAR-CLIENTES-EJEMPLO.
      *--------------------------------------*
       MOSTRAR-MENU-PRINCIPAL.
           DISPLAY "=========================="
           DISPLAY "====  MENU PRINCIPAL  ===="
           DISPLAY "=========================="
           DISPLAY "1 - Gestion de Clientes"
           DISPLAY "2 - Operaciones Bancarias"
           DISPLAY "3 - Consultas y Reportes"
           DISPLAY "9 - Salir del sistema"
           DISPLAY " "
           DISPLAY "Seleccione opcion (1-3, 9): "
           ACCEPT WS-OPCION.
      *--------------------------------------*
       PROCESAR-OPCION.
           EVALUATE WS-OPCION
               WHEN 1
                   PERFORM MENU-CLIENTES
               WHEN 2
                   PERFORM MENU-OPERACIONES
               WHEN 3
                   PERFORM MENU-CONSULTAS
               WHEN 9
                   MOVE 'S' TO WS-SALIR
               WHEN OTHER
                   DISPLAY "ERROR: Opcion no valida. Intente de nuevo."
           END-EVALUATE.
      *--------------------------------------*
       MENU-CLIENTES.
           DISPLAY " "
           DISPLAY "============================="
           DISPLAY "===  GESTION DE CLIENTES  ==="
           DISPLAY "============================="
           DISPLAY "1 - Alta de nuevo cliente"
           DISPLAY "2 - Modificar cliente"
           DISPLAY "3 - Eliminar cliente"
           DISPLAY "4 - Volver al menu principal"
           DISPLAY " "
           DISPLAY "Opcion: "
           ACCEPT WS-OPCION

           EVALUATE WS-OPCION
               WHEN 1 PERFORM ALTA-CLIENTE
               WHEN 2 PERFORM MODIFICAR-CLIENTE
               WHEN 3 PERFORM ELIMINAR-CLIENTE
               WHEN 4 CONTINUE
               WHEN OTHER
                   DISPLAY "Opcion no valida"
           END-EVALUATE.
      *--------------------------------------*
       MENU-OPERACIONES.
           DISPLAY " "
           DISPLAY "============================="
           DISPLAY "=== OPERACIONES BANCARIAS ==="
           DISPLAY "============================="
           DISPLAY "1 - Realizar deposito"
           DISPLAY "2 - Realizar retiro"
           DISPLAY "3 - Realizar transferencia"
           DISPLAY "4 - Volver al menu principal"
           DISPLAY " "
           DISPLAY "Opcion: "
           ACCEPT WS-OPCION

           EVALUATE WS-OPCION
               WHEN 1 PERFORM REALIZAR-DEPOSITO
               WHEN 2 PERFORM REALIZAR-RETIRO
               WHEN 3 PERFORM REALIZAR-TRANSFERENCIA
               WHEN 4 CONTINUE
               WHEN OTHER
                   DISPLAY "Opcion no valida"
           END-EVALUATE.

      *--------------------------------------*
       MENU-CONSULTAS.
           DISPLAY " "
           DISPLAY "===================================="
           DISPLAY "===     CONSULTAS Y REPORTES     ==="
           DISPLAY "===================================="
           DISPLAY "1 - Consultar cliente por ID."
           DISPLAY "2 - Listar todos los clientes."
           DISPLAY "3 - Consultar saldo total del banco."
           DISPLAY "4 - Volver al menu principal."
           DISPLAY " "
           DISPLAY "Opcion: "
           ACCEPT WS-OPCION

           EVALUATE WS-OPCION
               WHEN 1 PERFORM CONSULTAR-CLIENTE-ID
               WHEN 2 PERFORM LISTAR-TODOS-CLIENTES
               WHEN 3 PERFORM MOSTRAR-SALDO-TOTAL
               WHEN 4 CONTINUE
               WHEN OTHER
                   DISPLAY "Opcion no valida"
           END-EVALUATE.

      *--------------------------------------*
       ALTA-CLIENTE.
           DISPLAY " "
           DISPLAY "-----------------------------"
           DISPLAY "--- ALTA DE NUEVO CLIENTE ---"
           DISPLAY "-----------------------------"

           IF WS-TOTAL-CLIENTES >= 10
               DISPLAY "ERROR: Base de datos llena (10 clientes maximo)"
               EXIT PARAGRAPH
           END-IF.

           ADD 1 TO WS-TOTAL-CLIENTES
           MOVE WS-TOTAL-CLIENTES TO WS-ID

           DISPLAY "ID asignado: " WS-ID
           DISPLAY "Nombre completo: "
           ACCEPT WS-NOMBRE
           DISPLAY "DNI: "
           ACCEPT WS-DNI
           DISPLAY "Saldo inicial: "
           ACCEPT WS-SALDO

           MOVE WS-ID     TO WS-CLI-ID(WS-TOTAL-CLIENTES)
           MOVE WS-NOMBRE TO WS-CLI-NOMBRE(WS-TOTAL-CLIENTES)
           MOVE WS-DNI    TO WS-CLI-DNI(WS-TOTAL-CLIENTES)
           MOVE WS-SALDO  TO WS-CLI-SALDO(WS-TOTAL-CLIENTES)

           DISPLAY " "
           DISPLAY "Cliente añadido con exito."
           DISPLAY "Total clientes: " WS-TOTAL-CLIENTES.

      *--------------------------------------*
       LISTAR-TODOS-CLIENTES.
           DISPLAY " "
           DISPLAY "---------------------------------------------------"
           DISPLAY "---             LISTADO DE CLIENTES             ---"
           DISPLAY "---------------------------------------------------"

           IF WS-TOTAL-CLIENTES = 0
               DISPLAY "No hay clientes registrados."
               EXIT PARAGRAPH
           END-IF.

           PERFORM VARYING WS-INDICE FROM 1 BY 1
               UNTIL WS-INDICE > WS-TOTAL-CLIENTES
               MOVE WS-CLI-SALDO(WS-INDICE) TO WS-SALDO-FORMATO
               MOVE WS-CLI-ID(WS-INDICE) TO WS-ID-FORMATO

               DISPLAY "-----------------------------------------------"
               DISPLAY "CLIENTE " WS-ID-FORMATO ":"
               DISPLAY "  Nombre: " WS-CLI-NOMBRE(WS-INDICE)
               DISPLAY "  DNI:    " WS-CLI-DNI(WS-INDICE)
               DISPLAY "  Saldo:  " WS-SALDO-FORMATO " EUR"
               DISPLAY "-----------------------------------------------"
           END-PERFORM

           DISPLAY "Total: " WS-TOTAL-CLIENTES " clientes"
           DISPLAY " ".

      *--------------------------------------*
       CONSULTAR-CLIENTE-ID.
           DISPLAY " "
           DISPLAY "--- CONSULTAR CLIENTE POR ID ---"
           DISPLAY "ID del cliente (1-" WS-TOTAL-CLIENTES "): "
           ACCEPT WS-ID

           IF WS-ID < 1 OR WS-ID > WS-TOTAL-CLIENTES
               DISPLAY "ERROR: ID no valido."
               EXIT PARAGRAPH
           END-IF.

           MOVE WS-CLI-SALDO(WS-ID) TO WS-SALDO-FORMATO

           DISPLAY " "
           DISPLAY "--------------------------------"
           DISPLAY "-      DATOS DEL CLIENTE:      -"
           DISPLAY "--------------------------------"
           DISPLAY "ID:     " WS-ID
           DISPLAY "Nombre: " WS-CLI-NOMBRE(WS-ID)
           DISPLAY "DNI:    " WS-CLI-DNI(WS-ID)
           DISPLAY "Saldo:  " WS-SALDO-FORMATO " EUR".

      *--------------------------------------*
       REALIZAR-DEPOSITO.
           DISPLAY " "
           DISPLAY "---------------------------------"
           DISPLAY "---     REALIZAR DEPOSITO     ---"
           DISPLAY "---------------------------------"
           DISPLAY "ID del cliente (1-" WS-TOTAL-CLIENTES "): "
           ACCEPT WS-ID

           IF WS-ID < 1 OR WS-ID > WS-TOTAL-CLIENTES
               DISPLAY "ERROR: Cliente no encontrado."
               EXIT PARAGRAPH
           END-IF.

           DISPLAY "Cliente: " WS-CLI-NOMBRE(WS-ID)
           DISPLAY "Saldo actual: " WS-CLI-SALDO(WS-ID) " EUR"
           DISPLAY "Cantidad a depositar: "
           ACCEPT WS-SALDO

           ADD WS-SALDO TO WS-CLI-SALDO(WS-ID)

           DISPLAY " "
           DISPLAY "Deposito realizado con exito."
           DISPLAY "Nuevo saldo: " WS-CLI-SALDO(WS-ID) " EUR".

      *--------------------------------------*
       REALIZAR-RETIRO.
           DISPLAY " "
           DISPLAY "---------------------------------"
           DISPLAY "---      REALIZAR RETIRO      ---"
           DISPLAY "---------------------------------"
           PERFORM CONSULTAR-CLIENTE-ID

           DISPLAY "Cantidad a retirar: "
           ACCEPT WS-SALDO

           IF WS-SALDO > WS-CLI-SALDO(WS-ID)
               DISPLAY "ERROR: Saldo insuficiente."
               EXIT PARAGRAPH
           END-IF.

           SUBTRACT WS-SALDO FROM WS-CLI-SALDO(WS-ID)

           DISPLAY "Retiro realizado con exito."
           DISPLAY "Nuevo saldo: " WS-CLI-SALDO(WS-ID) " EUR".

      *--------------------------------------*
       CARGAR-CLIENTES-EJEMPLO.
      * 3 clientes de ejemplo para probar
           MOVE 0 TO WS-TOTAL-CLIENTES

           ADD 1 TO WS-TOTAL-CLIENTES
           MOVE WS-TOTAL-CLIENTES TO WS-CLI-ID(WS-TOTAL-CLIENTES)
           MOVE "Marina Monterrubio Saez"
               TO WS-CLI-NOMBRE(WS-TOTAL-CLIENTES)
           MOVE "12345678A"
               TO WS-CLI-DNI(WS-TOTAL-CLIENTES)
           MOVE 1583.52
               TO WS-CLI-SALDO(WS-TOTAL-CLIENTES)

           ADD 1 TO WS-TOTAL-CLIENTES
           MOVE WS-TOTAL-CLIENTES TO WS-CLI-ID(WS-TOTAL-CLIENTES)
           MOVE "Sergio Olmo Rodriguez"
               TO WS-CLI-NOMBRE(WS-TOTAL-CLIENTES)
           MOVE "87654321B"
               TO WS-CLI-DNI(WS-TOTAL-CLIENTES)
           MOVE 968.96
               TO WS-CLI-SALDO(WS-TOTAL-CLIENTES)

           ADD 1 TO WS-TOTAL-CLIENTES
           MOVE WS-TOTAL-CLIENTES TO WS-CLI-ID(WS-TOTAL-CLIENTES)
           MOVE "Victor Martinez Polo"
               TO WS-CLI-NOMBRE(WS-TOTAL-CLIENTES)
           MOVE "11223344C"
               TO WS-CLI-DNI(WS-TOTAL-CLIENTES)
           MOVE 7831.71
               TO WS-CLI-SALDO(WS-TOTAL-CLIENTES).

      *--------------------------------------*
       MODIFICAR-CLIENTE.
           DISPLAY " "
           DISPLAY "(En desarrollo... Disculpe las molestias)".

       ELIMINAR-CLIENTE.
           DISPLAY " "
           DISPLAY "(En desarrollo... Disculpe las molestias)".

       REALIZAR-TRANSFERENCIA.
           DISPLAY " "
           DISPLAY "(En desarrollo... Disculpe las molestias)".

       MOSTRAR-SALDO-TOTAL.
           DISPLAY " "
           DISPLAY "--------------------------------"
           DISPLAY "--- SALDO TOTAL DEL BANCO    ---"
           DISPLAY "--------------------------------"

      * VERIFICAR QUE EXISTAN CLIENTES PRIMERO
           IF WS-TOTAL-CLIENTES = 0
               DISPLAY "No hay clientes registrados."
               DISPLAY "Saldo total: 0.00 EUR"
               EXIT PARAGRAPH
           END-IF.

      * VARIABLE PARA ACUMULAR EL SALDO
           MOVE ZEROS TO WS-SALDO.

      * SUMA DE SALDOS
           PERFORM VARYING WS-INDICE FROM 1 BY 1
               UNTIL WS-INDICE > WS-TOTAL-CLIENTES
               ADD WS-CLI-SALDO(WS-INDICE) TO WS-SALDO
           END-PERFORM.

      * FORMATEO PARA MOSTRAR EL RESULTADO
           MOVE WS-SALDO TO WS-SALDO-FORMATO

           DISPLAY " "
           DISPLAY "====================================="
           DISPLAY "===       RESUMEN DEL BANCO       ==="
           DISPLAY "====================================="
           DISPLAY "Total clientes: " WS-TOTAL-CLIENTES
           DISPLAY "Saldo total:    " WS-SALDO-FORMATO " EUR"
           DISPLAY " "

      * CALCULO PROMEDIO
           COMPUTE WS-SALDO = WS-SALDO / WS-TOTAL-CLIENTES
           MOVE WS-SALDO TO WS-SALDO-FORMATO
           DISPLAY "Saldo promedio/cliente: " WS-SALDO-FORMATO " EUR".

      *--------------------------------------*
       FINALIZAR-SISTEMA.
           DISPLAY " "
           DISPLAY "========================================"
           DISPLAY "=  GRACIAS POR UTILIZAR NUESTRO BANCO  ="
           DISPLAY "=   Esperamos volver a verle pronto.   ="
           DISPLAY "========================================".

       END PROGRAM SISTEMA-BANCARIO.
