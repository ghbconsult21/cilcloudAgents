# 🛡️ Reglas Transversales — Ecosistema CICLOUD

> [!NOTE]
> Estas reglas aplican a toda tarea que involucre uno o más proyectos de CICLOUD. Las reglas propias de cada tecnología residen en el `AGENTS.md` de su repositorio.

---

## 📋 Matriz de Reglas Innegociables

| Ámbito | Regla Estricta | Verificación |
| :--- | :--- | :--- |
| 🔀 **Multitenancy** | Toda petición HTTP resuelve su BD mediante la cabecera **`Institucion: <id>`** (`API/dataBase.json`). **Prohibido** hardcodear nombres de BD. | Angular (`auth-interceptor.ts`) y Móvil (`NetworkClient.kt`) la inyectan automáticamente. |
| 🔌 **Contratos API** | **Nunca** exponer entidades de `DbModel` en respuestas HTTP; usar DTOs en `Model/RequestResponse` + AutoMapper. | Sincronizar cambios con `CIcloudFEAngular/src/app/models/` y `cicloud_movil/.../models/` (`@Serializable`). |
| 🇪🇸 **Idioma** | Toda UI, mensajes (`TitleMessage`, `TextMessage`), validaciones, comentarios y docs nuevos van en **español**. | Revisar textos visibles antes de finalizar. |
| 🗄️ **Scripts SQL** | El agente **puede ejecutar consultas de solo lectura** (`SELECT`, `sp_helptext`, `OBJECT_DEFINITION`, diagnóstico de datos/esquema) en SQL Server. Para **modificar cualquier objeto de BD** (tablas, vistas, procedimientos, funciones, triggers o datos `DDL`/`DML`), **debe preguntar primero al usuario** y luego generar un archivo `.sql` idempotente para que **el usuario lo ejecute manualmente** (local y producción). | Indicar siempre en cabecera si aplica a `GhbClientes` o a cada BD tenant (`CICLOUD_*`). |
| 🔐 **Seguridad y Git** | Los **5 directorios son repositorios `.git` independientes**. Prohibido commitear contraseñas, `.env` o `.bak/.mdf/.ldf`. | Usar siempre placeholders (`<SQL_PASSWORD>`) y no alterar repos ajenos a la tarea. |
| 🧪 **Ciclo de Corrección** | En los proyectos de código (**`CicloudBE`**, **`CIcloudFEAngular`** y **`cicloud_movil`**) **no se ejecuta `git commit` ni `git push`** hasta que el usuario **confirme que las pruebas manuales pasaron**. Mientras tanto, los cambios permanecen en el *working tree*. | Compilar, ejecutar SonarQube (`total: 0`) y entregar el checklist; **esperar la confirmación explícita** antes de commitear/publicar. |
| 🤖 **Delegación a OpenCode** | **Toda modificación de código fuente** (implementaciones, bugfixes, refactors y correcciones SonarQube) debe delegarse a **OpenCode** (`opencode run -m deepseek/deepseek-flash`). **Gemini / Antigravity** se reserva estrictamente para **análisis, arquitectura, decisiones técnicas, planificación, documentación y validación final**. | Enviar a OpenCode un prompt acotado con archivos/causa raíz exactos y validar compilación (`dotnet build` / `ng build`) al finalizar. |
