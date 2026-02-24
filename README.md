# 📊 Sistema de Encuestas & Dashboard Gerencial (API REST)

Este proyecto es una solución Full-Stack desarrollada en **Java (Servlets/JSP)** y **MySQL**, diseñada para recolectar feedback de clientes y visualizar métricas en tiempo real.

El proyecto simula una arquitectura desacoplada dividida en 3 capas lógicas dentro del mismo repositorio:

## 🚀 Arquitectura y Desafíos Técnicos Resueltos

### 1️⃣ Capa de Recolección (Frontend Público)
* Formulario web interactivo (`index.jsp`) con diseño responsivo y moderno.
* Experiencia de Usuario (UX) optimizada con etiquetas clickeables (`<label>`) y validaciones nativas.

### 2️⃣ Capa de Datos y API REST (Backend Java)
* **JPA / Hibernate:** Implementación del patrón de diseño **Singleton** (`EntityManagerFactory`) para optimizar las conexiones a la base de datos.
* Relaciones Relacionales (`@OneToMany`): Almacenamiento eficiente separando las "Encuestas" de las "Respuestas" para máxima escalabilidad.
* **API REST (`SvAPIRespuestas`):** Un endpoint que expone los datos de la base de datos en formato **JSON** utilizando la librería `Gson`, permitiendo que cualquier cliente externo consuma la información.

### 3️⃣ Capa de Análisis (Dashboard Gerencial)
* Un panel de control (`estadisticas.jsp`) que actúa como un cliente independiente.
* Consume los datos de la API mediante **JavaScript (`fetch`)** de forma asíncrona.
* Visualización dinámica de datos utilizando **Chart.js**, calculando porcentajes y agrupaciones en tiempo real desde el lado del cliente (Client-Side Rendering) para no sobrecargar el servidor.