Manual de Uso - Sistema Bancario COBOL

Cómo Ejecutar el Programa

    1. Abrir en OpenCobolIDE:
    - Abre el archivo BANCO.cbl
    - Presiona F8 para compilar
    - Presiona F9 para ejecutar


Menú Principal

    Al iniciar el programa verás:

    ========================
    ==== MENU PRINCIPAL ====
    ========================
    1 - Gestion de Clientes
    2 - Operaciones Bancarias
    3 - Consultas y Reportes
    9 - Salir del sistema


Funciones Disponibles

    1. Gestión de Clientes
        - Alta de cliente: Añade nuevos clientes al sistema
        - El sistema asigna un ID automáticamente
        - Se pide: Nombre, DNI y saldo inicial

    2. Operaciones Bancarias  
        - Depósito: Añade dinero a una cuenta
        - Retiro: Retira dinero (con validación de saldo)
        - Se necesita el ID del cliente

    3. Consultas y Reportes
        - Consultar cliente: Ver datos por ID
        - Listar todos: Muestra todos los clientes
        - Saldo total: Muestra el saldo total del banco

Datos de Ejemplo

    El sistema viene con 3 clientes de prueba:
    - Cliente 1: Marina Monterrubio Saez (1,583.52 EUR)
    - Cliente 2: Sergio Olmo Rodriguez (968.96 EUR)  
    - Cliente 3: Victor Martinez Polo (7,831.71 EUR)

Consejos Rápidos

    - IDs: Números del 1 al número de clientes
    - Saldo: Usar punto decimal (ejemplo: 1000.50)
    - Máximo: 10 clientes en el sistema
    - Salir: Opción 9 del menú principal

Solución de Problemas Típicos

    - "Base de datos llena": Ya hay 10 clientes
    - "ID no válido": El ID no existe
    - "Saldo insuficiente": No hay dinero para retirar

---

Para más información, revise el código fuente o envíe un mensaje a la siguiente dirección de correo electrónico:
rosalia.lg20@gmail.com
