# Transporte VIP - Spring Boot + JSP

## Estructura
```
src/main/webapp/WEB-INF/jsp/   → vistas JSP
src/main/java/                 → controlador Spring MVC
Dockerfile                     → build Maven + Tomcat
```

## Correr local con Docker
```bash
docker build -t transporte-vip .
docker run -p 8080:8080 transporte-vip
# Abrir http://localhost:8080
```

## Deploy en Render
1. Subir este proyecto a GitHub
2. Entrar a https://render.com → **New → Web Service**
3. Conectar el repositorio de GitHub
4. Configurar:
   - **Environment:** Docker
   - **Dockerfile Path:** `./Dockerfile`
   - **Port:** 8080
5. Clic en **Deploy**

Render detecta el Dockerfile automáticamente y construye la imagen.
La variable `PORT` la inyecta Render solo, no hace falta configurarla.
