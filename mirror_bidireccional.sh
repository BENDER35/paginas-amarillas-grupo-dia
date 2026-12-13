#!/bin/bash
# Mirror bidireccional para Paginas Amarillas de Grupo Dia
# Sincroniza entre GitHub y GitLab

echo "=== Mirror Bidireccional Paginas Amarillas Grupo Dia ==="
echo ""

# Function to push to GitHub
sync_github() {
    echo "Sincronizando con GitHub..."
    if git push origin master > /dev/null 2>&1; then
        echo "✓ GitHub sincronizado correctamente"
    else
        echo "✗ Error al sincronizar GitHub"
    fi
    echo ""
}

# Function to push to GitLab
sync_gitlab() {
    echo "Sincronizando con GitLab..."
    # Verificar si el remote existe
    if git remote get-url gitlab > /dev/null 2>&1; then
        if git push gitlab master > /dev/null 2>&1; then
            echo "✓ GitLab sincronizado correctamente"
        else
            echo "✗ Error al sincronizar GitLab"
            echo "  Posible causa: El proyecto no existe en GitLab o no tienes permisos"
            echo "  Solución: Crea el proyecto en https://gitlab.com/BENDER35/paginas-amarillas-grupo-dia"
        fi
    else
        echo "  Remote 'gitlab' no configurado"
        echo "  Para configurar: git remote add gitlab https://gitlab.com/BENDER35/paginas-amarillas-grupo-dia.git"
    fi
    echo ""
}

# Function to check status
check_status() {
    echo "=== Estado actual ==="
    echo "Remotes:"
    git remote -v
    echo ""
    echo "Branches:"
    git branch -a
    echo ""
}

# Main script logic
case "${1:-check}" in
    github)
        check_status
        sync_github
        ;;
    gitlab)
        check_status
        sync_gitlab
        ;;
    bidirectional)
        echo "Ejecutando mirror bidireccional..."
        echo "1. Sincronizando GitHub..."
        sync_github
        echo "2. Sincronizando GitLab..."
        sync_gitlab
        echo "3. Verificando estado..."
        check_status
        echo ""
        echo "=== Mirror bidireccional completado ==="
        ;;
    setup)
        echo "Configurando mirror bidireccional..."
        echo "Asegúrate de haber creado el proyecto en GitLab primero:"
        echo "  https://gitlab.com/BENDER35/paginas-amarillas-grupo-dia"
        echo ""
        echo "Luego ejecuta:"
        echo "  git remote add gitlab https://gitlab.com/BENDER35/paginas-amarillas-grupo-dia.git"
        echo "  ./mirror_bidireccional.sh bidirectional"
        ;;
    *)
        echo "Uso: $0 {github|gitlab|bidirectional|setup}"
        echo "  github   - Sincronizar solo GitHub"
        echo "  gitlab   - Sincronizar solo GitLab"
        echo "  bidirectional - Mirror bidireccional completo"
        echo "  setup    - Configurar remotes"
        exit 1
        ;;
esac
