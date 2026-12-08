# ¿Quién hizo qué?

Frontend Angular para organizar tareas y gastos de pisos compartidos.

## Desarrollo local

1. Inicia la API Spring Boot en `http://localhost:8080/api`.
2. Asegúrate de que la API permite CORS desde `http://localhost:4200` y que Spring Security deja pasar las peticiones `OPTIONS` de preflight sin autenticación.
3. Ejecuta `npm start` y abre `http://localhost:4200`.

La URL base de la API se configura con `API_BASE_URL2` en `.env`; por defecto es
`http://localhost:8080/api`. El inicio de sesión usa `POST /auth/login` y el registro
usa `POST /usuarios`.

## Docker

Construye la imagen indicando la URL de la API accesible desde el navegador:

```sh
docker build --build-arg API_BASE_URL2=https://api.ejemplo.com/api -t proyecto-servidor .
docker run --rm -p 4000:4000 proyecto-servidor
```

`API_BASE_URL2` queda configurada durante la compilación del frontend; cambiarla al
ejecutar el contenedor no modifica la URL incluida en la aplicación.

## Cloudflare Pages

Este proyecto genera SSR por defecto. Para publicarlo como una página estática,
configura Cloudflare Pages con estos valores:

- **Build command:** `npm run build -- --configuration=production,cloudflare`
- **Build output directory:** `dist/proyecto_servidor/browser`
- **Root directory:** la raíz del repositorio

Define `API_BASE_URL2` en las variables de entorno de build de Pages, por ejemplo
`https://spring-servidor-proyecto.onrender.com/api`, y vuelve a desplegar. El archivo
`.env` local está excluido de Git y no se sube a Cloudflare.

HTTP sin TLS solo está permitido para `localhost` en desarrollo. En otros entornos,
configura `API_BASE_URL2` con una URL `https://`. La API debe terminar TLS, guardar
contraseñas con un hash robusto (por ejemplo Argon2id o bcrypt) y limitar CORS a los
orígenes necesarios; el frontend no puede sustituir esas protecciones.

En el inicio de sesión, “Mantener sesión iniciada” guarda el token en el almacenamiento
persistente del navegador; sin marcarlo, se conserva solo en la sesión actual. El
almacenamiento del navegador es accesible desde JavaScript; para mayor protección,
la API debería gestionar la sesión con una cookie `HttpOnly`, `Secure` y `SameSite`.

## GitHub Pages

El workflow `Deploy to GitHub Pages` compila y publica el sitio estático al hacer
push a `master` o al iniciarlo manualmente desde la pestaña **Actions**. En
**Settings → Pages → Build and deployment**, selecciona **GitHub Actions** como
origen de publicación.

Configura `API_BASE_URL2` como variable de Actions del repositorio con la URL HTTPS
pública de la API, por ejemplo `https://api.ejemplo.com/api`. Este valor queda
incluido en el frontend y es público; no debe contener credenciales. La API debe
permitir CORS desde `https://rauliker.github.io`.

El workflow configura la ruta base del repositorio y publica un `404.html` como
fallback para que las rutas Angular funcionen al abrirlas directamente.

## Validación

- `npm test` ejecuta las pruebas unitarias.
- `npm run build` compila la aplicación.
