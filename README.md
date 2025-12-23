# Sistema Solar 3D – Processing & POO

Simulación tridimensional e interactiva del sistema solar desarrollada en **Processing**, utilizando **programación orientada a objetos (POO)** para modelar planetas, órbitas y comportamientos de forma modular, educativa y extensible.

---

## Descripción del proyecto
Este proyecto representa el sistema solar en un entorno 3D donde cada planeta es tratado como un objeto independiente con atributos físicos y visuales propios. La simulación permite observar el movimiento orbital de los planetas alrededor del sol y explorar el sistema desde distintos ángulos mediante una cámara interactiva.

El enfoque principal es combinar **visualización, lógica de programación y aprendizaje**, organizando el sistema en clases reutilizables que facilitan su comprensión y futuras mejoras.

---

## Conceptos aplicados
- Programación Orientada a Objetos (POO)
- Encapsulación y responsabilidad única
- Simulación de movimiento orbital
- Modelado 3D en Processing
- Uso de librerías externas (PeasyCam)

---

## Estructura del proyecto
- **Sketch_Sistema.pde**  
  Clase principal que controla la simulación, inicializa los planetas, gestiona las órbitas y la cámara 3D.

- **Planet.pde**  
  Representa cada planeta como un objeto con atributos como radio, distancia al sol, periodo orbital, rotación y textura.

- **SegundaVentana.pde**  
  Ventana informativa adicional que muestra datos del planeta seleccionado mediante el teclado.

---

## ¿Cómo funciona?
- Se visualiza el sol y los planetas orbitando en un entorno 3D.
- El usuario puede explorar el sistema mediante una cámara interactiva.
- Con las teclas numéricas **1 a 9** se selecciona un planeta.
- La información del planeta seleccionado se muestra en una segunda ventana.
- El movimiento y la rotación se actualizan automáticamente conforme avanza el tiempo simulado.

---

## Tecnologías utilizadas
- Processing
- Java
- PeasyCam

---

## Posibles mejoras futuras
- Extraer la información directamente desde los objetos `Planet`
- Mejorar la precisión de las órbitas
- Agregar satélites naturales
- Controlar la velocidad del tiempo
- Incorporar más interactividad

---

## Autores
- Jacquelin Velázquez Ramírez  
- Emilio Estrada Pérez  

Proyecto académico – Programación Orientada a Objetos  
Tecnológico de Monterrey, Campus Toluca
