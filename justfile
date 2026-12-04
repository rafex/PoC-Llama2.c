set dotenv-load := false

default:
    @just --list

# Descarga o actualiza el código upstream
fetch:
    git -C build/llama2.c pull --ff-only

# Compila los ejecutables upstream en modo optimizado para la CPU local
compile:
    make compile

# Compila e instala bajo /opt/llama2.c, requiere sudo
install:
    make install

# Muestra las versiones instaladas y la versión activa
versions:
    make install-list

# Elimina los resultados de compilación local
clean:
    make clean
