# PoC-Llama2.c

Proyecto local para compilar y administrar [karpathy/llama2.c](https://github.com/karpathy/llama2.c). El código upstream se conserva en `build/llama2.c` y este repositorio provee tareas de actualización, compilación e instalación versionada.

## Inicio rápido

```sh
just fetch
just compile
just install
```

Los binarios se instalan en `/opt/llama2.c/versions/<fecha>-<arquitectura>` y se activan mediante `/opt/llama2.c/current`. Los comandos quedan disponibles como `llama2-run` y `llama2-runq`.

Consulta [la guía de instalación](docs/setup/getting-started.md) para descargar un checkpoint pequeño de TinyStories y ejecutarlo.
