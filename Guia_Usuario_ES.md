# Guía de Usuario: Paginas Amarillas de Grupo Día (Español)

## Bienvenido
Esta aplicación le permite consultar los datos de contacto y las personas de referencia de Grupo Día y Supermercados Día.

## Características
- Ver todos los datos de contacto
- Buscar personas por rol o posición
- Información de sedes y oficinas

## Instalación y Ejecución

### En Windows
1. Asegúrese de tener .NET 10.0 instalado
2. Ejecute: `dotnet run -c Release`
3. O execute el ejecutable directo desde `bin/Release/`

### En Linux
1. Asegúrese de tener Java JDK instalado
2. Compile: `javac src/Main.java -d out`
3. Ejecute: `java -cp out Main`

## Uso diario

### Ver todos los contactos
Ejecute la aplicación sin argumentos. Mostrará:
- Nombre y rol de cada persona
- Dirección de email
- Número de teléfono
- Sedes de Supermercados Día

### Buscar por rol
Use el siguiente formato:
- `.net run -c Release -- "Rol"` en Windows
- `java -cp out Main "Rol"` en Linux

Ejemplos de búsqueda:
- "Director General"
- "Gerente"
- "Comunicación"
- "Marketing"

## Datos de Contacto Incluidos

1. **Juan Pérez** - Director General
2. **María González** - Responsable Relaciones Institucionales
3. **Carlos Rodríguez** - Gerente de Operaciones
4. **Laura Fernández** - Jefa de Comunicación
5. **Pedro Sánchez** - Subdirector de Marketing

## Sedes de Supermercados Día
- Oficina Central: Calle Ayala, 41, 28006 Madrid
- Supermercados Día - Barcelona: Av. Diagonal, 118, 08006 Barcelona
- Supermercados Día - Valencia: Av. del Regne de València, 2, 46005 Valencia
- Supermercados Día - Sevilla: Ctra. de Utrera, km 1, 41018 Sevilla