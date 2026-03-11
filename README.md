# 🐾 Clínica Veterinaria – Base de Datos

## 📌 Descripción
Este proyecto implementa una base de datos en **PostgreSQL** para gestionar la información de una clínica veterinaria.  
Permite almacenar y relacionar datos de:
- Dueños de mascotas
- Mascotas
- Profesionales veterinarios
- Atenciones realizadas

## 🗂️ Estructura de Tablas
- **duenos**: información de los propietarios (nombre, dirección, teléfono).  
- **mascotas**: datos de las mascotas (nombre, tipo, fecha de nacimiento, dueño).  
- **profesionales**: veterinarios y sus especialidades.  
- **atenciones**: registro de consultas y tratamientos, vinculados a mascota y profesional.

## 🔗 Relaciones
- Un **dueño** puede tener varias **mascotas**.  
- Una **mascota** puede tener múltiples **atenciones**.  
- Cada **atención** está asociada a un **profesional**.

## ▶️ Instalación y Uso
1. Crear la base de datos:
   ```sql
   CREATE DATABASE clinica_veterinaria;
   2. 	Ejecutar el script de creación de tablas.
3. 	Insertar datos de prueba con los  provistos.
4. 	Probar consultas de ejemplo para verificar la integridad

✍️ Autor: Patricio Barahona y estudiante Teresa Olivares, Proyecto académico de base de datos en PostgreSQL
📅 Año: 2026

---
## 📐 Diagrama Entidad-Relación (ER)


    ┌───────────────┐
    │    Duenos     │
    │───────────────│
    │ id (PK)       │
    │ nombre        │
    │ direccion     │
    │ telefono      │
    └───────┬───────┘
            │ 1..*
            │
            │
    ┌───────▼───────┐
    │   Mascotas    │
    │───────────────│
    │ id (PK)       │
    │ nombre        │
    │ tipo          │
    │ fecha_nac.    │
    │ id_dueno (FK) │
    └───────┬───────┘
            │ 1..*
            │
            │
    ┌───────▼────────┐
    │   Atenciones   │
    │────────────────│
    │ id (PK)        │
    │ fecha_atencion │
    │ descripcion    │
    │ id_mascota (FK)│
    │ id_profesional │
    └───────┬────────┘
            │
            │ *..1
    ┌───────▼────────┐
    │ Profesionales  │
    │────────────────│
    │ id (PK)        │
    │ nombre         │
    │ especialidad   │
    └────────────────┘

    
---

### 📊 Explicación del diagrama
- **Dueños → Mascotas**: relación uno a muchos (un dueño puede tener varias mascotas).  
- **Mascotas → Atenciones**: relación uno a muchos (una mascota puede tener varias atenciones).  
- **Profesionales → Atenciones**: relación uno a muchos (un profesional puede atender múltiples consultas).  

---

