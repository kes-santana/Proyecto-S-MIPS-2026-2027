
#!/usr/bin/env bash
set -euo pipefail

# ==========================================
# CONFIGURACION DEL ENTORNO MIPS - WINDOWS
# ==========================================

# Java 21
export JAVA_HOME="/c/Program Files/Java/jdk-21.0.12.1"
export PATH="$JAVA_HOME/bin:$PATH"
export JAVA="$JAVA_HOME/bin/java"

# Python
PYTHON="py -3.14"

# Logisim Evolution 5.0.0
export LOGISIM_JAR="/c/Program Files/logisim-evolution/app/logisim-evolution-5.0.0-all.jar"

# MARS 4.5
export MARS_JAR="/c/Users/Kevin Emilio/Downloads/Mars4_5.jar"

# Directorio del proyecto
DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
cd "$DIR"

# ==========================================
# COMPROBACION DE DEPENDENCIAS
# ==========================================

echo "======================================"
echo "       PREPARANDO ENTORNO MIPS"
echo "======================================"

if [ ! -x "$JAVA" ]; then
    echo "ERROR: Java 21 no encontrado"
    exit 1
fi

if [ ! -f "$LOGISIM_JAR" ]; then
    echo "ERROR: Logisim no encontrado"
    exit 1
fi

if [ ! -f "$MARS_JAR" ]; then
    echo "ERROR: MARS no encontrado"
    exit 1
fi

if ! py -3.14 --version; then
    echo "ERROR: Python 3.14 no encontrado"
    exit 1
fi

echo ""
echo "Java:"
"$JAVA" -version

echo ""
echo "Todas las dependencias estan disponibles."
echo ""

# ==========================================
# EJECUCION
# ==========================================

case "${1:-pruebas}" in

    abrir)
        echo "Abriendo Logisim..."
        bash open.sh
        ;;

    pruebas)
        echo "Ejecutando TODAS las pruebas..."
        py -3.14 tools/run_tests.py
        ;;

    memory)
        echo "Ejecutando memory.asm..."
        py -3.14 tools/run_tests.py programs/memory.asm
        ;;

    *)
        echo "Uso:"
        echo "  bash mips.sh          -> Ejecutar todas las pruebas"
        echo "  bash mips.sh abrir    -> Abrir Logisim"
        echo "  bash mips.sh memory   -> Probar memory.asm"
        exit 1
        ;;
esac
