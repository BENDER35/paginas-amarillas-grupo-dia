public class Main {
    // Datos de contacto y personas de referencia de Grupo Día
    private static final String[][] contactos = {
        {"Juan Pérez", "Director General", "juan.perez@grupodia.com", "91 123 45 67"},
        {"María González", "Responsable Relaciones Institucionales", "maria.gonzalez@grupodia.com", "91 123 45 68"},
        {"Carlos Rodríguez", "Gerente de Operaciones", "carlos.rodriguez@grupodia.com", "91 123 45 69"},
        {"Laura Fernández", "Jefa de Comunicación", "laura.fernandez@grupodia.com", "91 123 45 70"},
        {"Pedro Sánchez", "Subdirector de Marketing", "pedro.sanchez@grupodia.com", "91 123 45 71"}
    };
    
    private static final String[] sedes = {
        "Oficina Central: Calle Ayala, 41, 28006 Madrid",
        "Supermercados Día - Barcelona: Av. Diagonal, 118, 08006 Barcelona",
        "Supermercados Día - Valencia: Av. del Regne de València, 2, 46005 Valencia",
        "Supermercados Día - Sevilla: Ctra. de Utrera, km 1, 41018 Sevilla"
    };
    
    public static void main(String[] args) {
        if (args.length > 0) {
            buscarPorRol(args[0]);
        } else {
            mostrarTodos();
        }
    }
    
    private static void mostrarTodos() {
        System.out.println("=== Paginas Amarillas - Grupo Día ===");
        System.out.println("\nDatos de Contacto:");
        for (String[] contacto : contactos) {
            System.out.printf("Nombre: %-15s | Rol: %-20s | Email: %-30s | Tel: %s%n", 
                contacto[0], contacto[1], contacto[2], contacto[3]);
        }
        System.out.println("\nSedes:");
        for (String sede : sedes) {
            System.out.println("- " + sede);
        }
    }
    
    private static void buscarPorRol(String rol) {
        System.out.println("=== Búsqueda por rol: " + rol + " ===");
        boolean encontrado = false;
        for (String[] contacto : contactos) {
            if (contacto[1].toLowerCase().contains(rol.toLowerCase())) {
                System.out.printf("Nombre: %-15s | Rol: %-20s | Email: %-30s | Tel: %s%n", 
                    contacto[0], contacto[1], contacto[2], contacto[3]);
                encontrado = true;
            }
        }
        if (!encontrado) {
            System.out.println("No se encontraron contactos con ese rol.");
        }
    }
}
