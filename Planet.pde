// Planet.pde

class Planet {
  String name;
  float radiusKm, orbitKm, orbitDays, rotationDays;
  int moonCount;
  float radiusPx, orbitPx;
  float angle, spin;
  PShape body;
  // Atributos físicos (radio, distancia, periodos),
  // conteo de lunas y variables para dibujo/animación.

  Planet(String name, float radiusKm, float orbitKm,
         float orbitDays, float rotationDays,
         int moonCount, PImage tex) {
    this.name         = name;
    this.radiusKm     = radiusKm;
    this.orbitKm      = orbitKm;
    this.orbitDays    = orbitDays;
    this.rotationDays = rotationDays;
    this.moonCount    = moonCount;

    radiusPx = max(radiusKm * SIZE_SCALE, MIN_RADIUS_PX);
    float t = (log(orbitKm) - log(MIN_ORBIT_KM)) /
              (log(MAX_ORBIT_KM) - log(MIN_ORBIT_KM));
    orbitPx = lerp(ORBIT_INNER_PX, ORBIT_OUTER_PX, t);
    // Escala radio y mapea distancia con logaritmo
    // para distribuir bien las órbitas.

    body = createShape(SPHERE, radiusPx);
    body.setTexture(tex);
    body.setStroke(false);

    angle = random(TWO_PI);
    spin  = random(TWO_PI);
    // Crea la esfera texturizada y define ángulos iniciales.
  }

  void update() {
    angle += TWO_PI / (orbitDays * (ORBIT_TIME_SCALE/(0.3*mouseX)));
    spin  += TWO_PI / (rotationDays * ORBIT_TIME_SCALE);
    // Avanza la órbita modulada por mouseX y la rotación axial,
    // manteniendo relaciones proporcionales a datos reales.
  }

  void show() {
    pushMatrix();
      rotateY(angle);
      translate(orbitPx, 0, 0);
      rotateY(spin);
      noStroke();
      shape(body);
    popMatrix();
    // Dibuja el planeta en su posición orbital y rotación axial.
  }
}
