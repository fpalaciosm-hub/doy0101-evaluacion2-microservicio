# Informe Técnico: Observabilidad y Entornos Reales en DevOps
**Asignatura:** Ingeniería DevOps (DOY0101)  
**Evaluación:** Evaluación Parcial N°3  

---

## 1. Mapa del Pipeline CI/CD (IE4)
El flujo de trabajo automatizado implementado en GitHub Actions consta de las siguientes etapas secuenciales:
1. **Test:** Descarga el código, instala las dependencias de Python desde `requirements.txt` y ejecuta pruebas unitarias automatizadas con `pytest`.
2. **Security Audit and Quality Gate (Freno Automático):** Ejecuta un script personalizado para auditar la presencia de credenciales o secretos expuestos. Si este script detecta un fallo, el pipeline se detiene inmediatamente (Mecanismo de Freno), impidiendo el paso a producción.
3. **Continuous Deployment to AWS EKS:** Despliega de forma declarativa los manifiestos de la carpeta `/k8s` (`deployment.yaml` y `service.yaml`) hacia el clúster de Amazon EKS.

---

## 2. Justificación de Decisiones Técnicas basadas en Datos (IE4)
Para garantizar la estabilidad del microservicio en producción, el equipo tomará acciones operativas basadas en las métricas del Dashboard:

* **Métrica: Consumo de CPU/Memoria (cgroup)**
  * *Decisión:* Si el consumo de memoria del Pod de la aplicación supera el 85% de forma sostenida durante 5 minutos, se gatillará una política de auto-escalado horizontal (HPA) para levantar una réplica adicional en AWS EKS y mitigar la carga.
* **Métrica: Tasa de Errores Registrados (Respuestas 5xx)**
  * *Decisión:* Si la tasa de respuestas HTTP 5xx supera el 2% en un intervalo de 10 minutos, el pipeline activará una alerta en nuestros canales de comunicación y se evaluará un Rollback inmediato a la versión anterior del contenedor.
* **Métrica: Duración del Despliegue (Deploy Job Duration)**
  * *Decisión:* Si el tiempo de compilación y subida a producción duplica su promedio habitual (sobre los 8 minutos), se iniciará una revisión del almacenamiento en caché del Dockerfile multi-etapa.

---
## 3. Conclusiones y Reflexiones Individuales Obligatorias

### Reflexión Individual: Felipe Palacios

En este módulo aprendí que la observabilidad en DevOps no es solo medir si un sistema funciona, a través de sus logs, métricas y trazas para anticiparnos a los problemas. Respecto al desafío práctico, programar el freno automático del pipeline para detener el despliegue al detectar la AWS_SECRET_KEY expuesta en app.py me pareció una de las partes más complicadas. Fue bueno ver cómo la teoría de DevSecOps se vuelve real, convirtiendo al pipeline en un filtro que ataja el error humano antes de que sea tarde. En el mundo real, una sola clave filtrada en producción puede abrirle la puerta a atacantes, generar costos en la nube y arruinar la reputación de una empresa, por lo que automatizar este bloqueo es vital para proteger la infraestructura desde el primer minuto.



## Declaración del Uso de Inteligencia Artificial (IA)
En conformidad con los lineamientos de la institución, se declara que se utilizó asistencia de Inteligencia Artificial de manera ética como herramienta de apoyo. Su uso se limitó a la optimización de la estructura del pipeline de CI/CD (GitHub Actions), la revisión de la sintaxis del código y el diseño metodológico de la lista de verificación para el aseguramiento de la calidad de este informe. Todos los análisis técnicos, lógicas de negocio, configuraciones del microservicio y conclusiones presentadas son de autoría exclusiva del equipo.



