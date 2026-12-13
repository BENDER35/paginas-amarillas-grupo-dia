# User Guide: Paginas Amarillas de Grupo Día (English)

## Welcome
This application allows you to query contact data and reference persons from Grupo Día and Supermercados Día.

## Features
- View all contact data
- Search people by role or position
- Branch office and headquarters information

## Installation and Execution

### On Windows
1. Ensure .NET 10.0 is installed
2. Run: `dotnet run -c Release`
3. Or execute the direct executable from `bin/Release/`

### On Linux
1. Ensure Java JDK is installed
2. Compile: `javac src/Main.java -d out`
3. Run: `java -cp out Main`

## Daily Use

### View all contacts
Run the application without arguments. It will display:
- Name and role of each person
- Email address
- Phone number
- Supermercados Día branches

### Search by role
Use the following format:
- `.net run -c Release -- "Role"` on Windows
- `java -cp out Main "Role"` on Linux

Examples of search:
- "General Director"
- "Manager"
- "Communication"
- "Marketing"

## Included Contact Data

1. **Juan Pérez** - General Director
2. **María González** - Institutional Relations Manager
3. **Carlos Rodríguez** - Operations Manager
4. **Laura Fernández** - Communication Head
5. **Pedro Sánchez** - Marketing Subdirector

## Supermercados Día Branches
- Headquarters: Calle Ayala, 41, 28006 Madrid
- Supermercados Día - Barcelona: Av. Diagonal, 118, 08006 Barcelona
- Supermercados Día - Valencia: Av. del Regne de València, 2, 46005 Valencia
- Supermercados Día - Sevilla: Ctra. de Utrera, km 1, 41018 Sevilla