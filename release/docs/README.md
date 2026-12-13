# Paginas Amarillas de la Empresa Grupo Día

## Descripción
Aplicación de consulta de datos de contacto y personas de referencia de Grupo Día y Supermercados Día.

## Versiones Disponibles
- **Windows**: Aplicación .NET (PaginasAmarillasDia)
- **Linux**: Aplicación Java (PaginasAmarillasDia)

## Cómo ejecutar

### En Windows (.NET)
```bash
cd PaginasAmarillasDia
dotnet run -c Release
```
O ejecutar el archivo compilado desde la línea de comandos.

### En Linux (Java)
```bash
cd PaginasAmarillasDia
javac src/Main.java -d out
java -cp out Main
```
O usar el script de ejecución incluido.

## Uso

### Mostrar todos los contactos
Sin argumentos, muestra todos los datos de contacto y sedes.

### Búsqueda por rol
```bash
# .NET
dotnet run -c Release -- "Director General"

# Java
java -cp out Main "Gerente"
```

## Datos incluidos
- 5 personas de contacto con nombre, rol, email y teléfono
- 4 sedes principales de Supermercados Día