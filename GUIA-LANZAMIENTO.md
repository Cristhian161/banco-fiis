# Guía: lanzar el Banco de Exámenes para toda la FIIS

La app ([index.html](index.html)) ya está lista para conectarse a un banco
compartido. Faltan dos cosas que requieren **tu cuenta** (Claude no puede
crear cuentas por ti): la base de datos y el hosting.

## Paso 1 — Base de datos compartida (Supabase, gratis)

1. Entra a <https://supabase.com> → **Start your project** → crea tu cuenta
   (puedes usar tu correo `@uni.pe` o GitHub).
2. **New project**: nombre `banco-fiis`, región *South America (São Paulo)*,
   y una contraseña de base de datos (guárdala).
3. En el menú lateral: **SQL Editor** → pega todo el contenido de
   [supabase.sql](supabase.sql) → **Run**. Esto crea la tabla `examenes` con
   permisos seguros: cualquiera puede leer y aportar, pero solo tú puedes
   editar o borrar (moderación desde **Table Editor**).
4. En **Project Settings → API Keys** copia dos valores:
   - **Project URL** (ej. `https://abcd1234.supabase.co`, en Settings → Data API)
   - la **Publishable key** (`sb_publishable_…`) — es pública por diseño.
     ⚠️ La **Secret key** (`sb_secret_…`) jamás va en la app ni se comparte.
5. Pégalos en `index.html`, al inicio del `<script>`, en la constante
   `BACKEND` — o simplemente dile a Claude "aquí están mis credenciales" y
   él los coloca y prueba la conexión.

## Paso 2 — Publicar la app con URL propia (GitHub Pages, gratis)

1. Crea tu cuenta en <https://github.com> si no tienes.
2. Instala GitHub CLI (`winget install GitHub.cli`) y ejecuta `gh auth login`.
3. Dile a Claude "publícalo en GitHub Pages" — con git y gh instalados puede
   crear el repositorio, subir el código y activar Pages contigo.
4. Resultado: una URL tipo `https://tuusuario.github.io/banco-fiis` que
   cualquier cachimbo abre desde su celular, sin instalar nada.

## Paso 3 — Cargar los exámenes reales

- Los PDFs viven en una carpeta compartida de Google Drive
  (permiso: *cualquier persona con el enlace → Lector*).
- Convención de nombres: `CODIGO_TIPO_PERIODO.pdf`
  (ej. `BQU01_EF_2025-1.pdf`, solucionario `BQU01_EF_2025-1_SOL.pdf`,
  prácticas con docente: `BQU01_PC3_Fukuda_2025-1.pdf`).
- Cada examen se registra desde la app: curso → pestaña → "Aportar un examen".
- Cuando el backend esté activo conviene vaciar la lista `SEED_EXAMENES` de
  `index.html` (los de ejemplo) para que todo viva en Supabase.

## Cómo queda funcionando

- **Con backend configurado**: todos ven los mismos exámenes; cada aporte se
  comparte al instante. Si alguien está sin señal, su aporte queda en su
  dispositivo con aviso "se guardó solo en tu dispositivo".
- **Sin backend** (tal como está hoy): modo local — cada quien ve los
  ejemplos + sus propios aportes.
- Moderación: entra a Supabase → Table Editor → `examenes` para corregir o
  borrar aportes con datos mal escritos o spam.
