Arquitectura del Sistema Bancario COBOL

    Visión General
        Sistema de gestión bancaria desarrollado en COBOL que simula operaciones de un banco. Diseñado como proyecto educativo con el fin de demostrar el proceso de aprendizaje autodidacta en sistemas legacy.

    Estructura Técnica

        Base de Datos
            - Tipo: Array en memoria (no persistente)
            - Capacidad: Máximo 10 clientes
            - Estructura por cliente:
                - ID (número único)
                - Nombre (30 caracteres)
                - DNI (9 caracteres)
                - Saldo (número con 2 decimales)

        Flujo del Programa

            INICIO → Cargar datos ejemplo → Bucle principal → Menús → Operaciones → Salir

        Menús Jerárquicos
            1. Menú Principal (3 opciones + salir)
            2. Submenús según la opción seleccionada
            3. Funciones específicas para cada operación

    Componentes Principales

        1. Gestión de Clientes
            - Alta de nuevos clientes
            - Asignación automática de ID
            - Validación de datos de entrada

        2. Operaciones Bancarias
            - Depósitos (suma al saldo)
            - Retiros (resta con validación de saldo)
            - Transferencias (en desarrollo)

        3. Sistema de Reportes
            - Consulta de cliente por ID
            - Listado completo de clientes
            - Cálculo de saldo total del banco

    Características Técnicas

        Validaciones Implementadas
            - Rango de opciones de menú
            - Existencia de cliente por ID
            - Saldo suficiente para retiros
            - Límite de capacidad del sistema

        Formateo de Salida
            - Números con separadores de miles (1,234.56)
            - Alineación de columnas
            - Mensajes de error descriptivos

    Limitaciones Actuales

        Diseño
            - Datos solo en memoria (se pierden al cerrar)
            - Capacidad fija de 10 clientes
            - Sin persistencia en archivos

        Funcionalidad
            - Operaciones básicas (sin transferencias completas)
            - Sin modificación/eliminación de clientes
            - Interfaz solo por consola

    Tecnologías Utilizadas

        Lenguaje y Herramientas
            - Lenguaje: COBOL (estándar)
            - Compilador: OpenCobolIDE
            - Control de versiones: Git
            - Plataforma: Windows con soporte COBOL

        Estructura de Código
            - Divisiones COBOL estándar (IDENTIFICATION, DATA, PROCEDURE)
            - Variables en WORKING-STORAGE SECTION
            - Subrutinas organizadas por función
            - Comentarios en español para claridad

    Consideraciones de Diseño

        Decisiones Tomadas

            Array frente a archivos: Simplicidad para demostración
            10 clientes máximo: Limitación deliberada para simplicidad
            Interfaz consola: Autenticidad de sistemas legacy

        Preparado para Mejoras

            Estructura modular facilita añadir funciones
            Validaciones base ya implementadas
            Código comentado para mejorar el mantenimiento