using System;

namespace PaginasAmarillasDia;

class Program
{
    // Datos de contacto y personas de referencia de Grupo Día
    static readonly Contacto[] contactos = new[]
    {
        new Contacto("Juan Pérez", "Director General", "juan.perez@grupodia.com", "91 123 45 67"),
        new Contacto("María González", "Responsable Relaciones Institucionales", "maria.gonzalez@grupodia.com", "91 123 45 68"),
        new Contacto("Carlos Rodríguez", "Gerente de Operaciones", "carlos.rodriguez@grupodia.com", "91 123 45 69"),
        new Contacto("Laura Fernández", "Jefa de Comunicación", "laura.fernandez@grupodia.com", "91 123 45 70"),
        new Contacto("Pedro Sánchez", "Subdirector de Marketing", "pedro.sanchez@grupodia.com", "91 123 45 71")
    };

    static readonly string[] sedes = new[]
    {
        "Oficina Central: Calle Ayala, 41, 28006 Madrid",
        "Supermercados Día - Barcelona: Av. Diagonal, 118, 08006 Barcelona",
        "Supermercados Día - Valencia: Av. del Regne de València, 2, 46005 Valencia",
        "Supermercados Día - Sevilla: Ctra. de Utrera, km 1, 41018 Sevilla"
    };

    static void Main(string[] args)
    {
        if (args.Length > 0)
        {
            BuscarPorRol(args[0]);
        }
        else
        {
            MostrarTodos();
        }
    }

    static void MostrarTodos()
    {
        Console.WriteLine("=== Paginas Amarillas - Grupo Día ===");
        Console.WriteLine("\nDatos de Contacto:");
        foreach (var contacto in contactos)
        {
            Console.WriteLine($"Nombre: {contacto.Nombre,-15} | Rol: {contacto.Rol,-20} | Email: {contacto.Email,-30} | Tel: {contacto.Telefono}");
        }
        Console.WriteLine("\nSedes:");
        foreach (var sede in sedes)
        {
            Console.WriteLine("- " + sede);
        }
    }

    static void BuscarPorRol(string rol)
    {
        Console.WriteLine($"=== Búsqueda por rol: {rol} ===");
        bool encontrado = false;
        foreach (var contacto in contactos)
        {
            if (contacto.Rol.ToLower().Contains(rol.ToLower()))
            {
                Console.WriteLine($"Nombre: {contacto.Nombre,-15} | Rol: {contacto.Rol,-20} | Email: {contacto.Email,-30} | Tel: {contacto.Telefono}");
                encontrado = true;
            }
        }
        if (!encontrado)
        {
            Console.WriteLine("No se encontraron contactos con ese rol.");
        }
    }
}

record Contacto(string Nombre, string Rol, string Email, string Telefono);
