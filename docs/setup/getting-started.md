# Instalación y primeros pasos

## Requisitos

Linux con Bash, GCC, GNU Make, Git y `just`. La instalación en `/opt/llama2.c` y los lanzadores de `/usr/local/bin` requieren `sudo`.

## Actualizar y compilar

```sh
just fetch
just compile
just install
```

## Ejecutar un modelo de muestra

Desde el directorio upstream:

```sh
cd build/llama2.c
wget https://huggingface.co/karpathy/tinyllamas/resolve/main/stories15M.bin
make run
./run stories15M.bin
```

El proyecto instala los binarios `llama2-run` y `llama2-runq`. Necesitan un checkpoint compatible con el formato de `llama2.c`.
