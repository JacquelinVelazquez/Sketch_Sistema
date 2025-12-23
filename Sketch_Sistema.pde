// Sketch_Sistema.pde
// Emilio Estrada Pérez || A01770665
// Jacquelin Velázquez Ramírez || A01773495

import peasy.*;
PeasyCam cam;
SegundaVentana segunda;

Planet[] planets;

// — Constantes de escala —
final float MIN_ORBIT_KM      =  57.9e6;
final float MAX_ORBIT_KM      = 5906e6;
final float ORBIT_INNER_PX    =    80;
final float ORBIT_OUTER_PX    =   650;
final float SIZE_SCALE        = 1/3000.0;
final float MIN_RADIUS_PX     =     4;
final float ORBIT_TIME_SCALE  =    60;
// Importa PeasyCam, declara variables globales y define
// las constantes para convertir valores reales a píxeles
// y el factor temporal (60 fps = 1 día simulado). Además define la variable de segunda ventana 

PImage[] tex   = new PImage[10];
PShape   sunShape;

void setup() {
  size(1200, 800, P3D);
  frameRate(60);
  sphereDetail(100);
  cam = new PeasyCam(this, 0, 0, 0, ORBIT_OUTER_PX * 1.75);
  cam.setRotations(PI/12, 0, 0);
  // Inicializa ventana 3D, cámara con ángulo inicial,
  // y ajusta detalle de esferas para suavidad.

  String[] names = {
    "sun","mercury","venus","earth","mars",
    "jupiter","saturn","uranus","neptune","pluto"
  };
  for (int i = 0; i < names.length; i++) {
    tex[i] = loadImage(names[i] + ".jpg");
    if (tex[i] == null) tex[i] = loadImage(names[i] + ".png");
  }
  // Carga texturas de disco “data/” probando JPG y PNG.

  sunShape = createShape(SPHERE, 60);
  sunShape.setTexture(tex[0]);
  sunShape.setStroke(false);
  // Crea la forma del Sol y aplica su textura sin contorno.

  String[] pnames = {"Mercury","Venus","Earth","Mars",
                     "Jupiter","Saturn","Uranus","Neptune","Pluto"};
  float[] radiiKm = {2439.7,6051.8,6371.0,3389.5,
                     69911.0,58232.0,25362.0,24622.0,1188.3};
  float[] orbitKm = {57.909e6,108.209e6,149.598e6,227.944e6,
                     778.340e6,1433.0e6,2870.658e6,4498.396e6,5906.376e6};
  float[] orbitDays   = {87.97,224.70,365.26,686.98,
                         4331.60,10759.0,30687.0,60190.0,90560.0};
  float[] rotationDays= {58.65,243.02,0.9973,1.0259,
                         0.4135,0.4440,0.7183,0.6713,153.292};
  int[]   moonCounts  = {0,0,1,2,95,274,28,16,5};
  // Define arrays con datos reales: radios, distancias,
  // periodos orbitales y de rotación, y cuenta de lunas.

  planets = new Planet[pnames.length];
  for (int i = 0; i < pnames.length; i++) {
    planets[i] = new Planet(pnames[i], radiiKm[i], orbitKm[i],
                            orbitDays[i], rotationDays[i],
                            moonCounts[i], tex[i+1]);
  }
  // Crea instancias de Planet con sus datos y texturas.

  // Crear instancia de la segunda ventana
  segunda = new SegundaVentana();
  String[] args = {"Segunda Ventana"};
  PApplet.runSketch(args, segunda);
}

void draw() {
  background(0);
  lights();
  pointLight(255,255,255, 0,0,0);
  // Limpia la pantalla, enciende luces y punto de luz central.

  pushMatrix();
    rotateX(HALF_PI);
    noFill();
    stroke(120,70);
    strokeWeight(1);
    for (Planet p : planets) {
      ellipse(0, 0, p.orbitPx * 2, p.orbitPx * 2);
    }
  popMatrix();
  // Dibuja órbitas en el plano XZ como elipses centradas.

  pushMatrix();
    noStroke();
    shape(sunShape);
  popMatrix();
  // Renderiza el Sol en el origen sin contorno.

  for (Planet p : planets) {
    p.update();
    p.show();
  }
  // Actualiza la posición de cada planeta y lo dibuja.
}

void keyPressed() {
  switch (key) {
    case '1': segunda.mostrarInfo("Mercurio", "Radio: 2,439.7 km\nÓrbita: 57.9 millones km\nPeriodo orbital: 87.97 días\nLunas: 0"); break;
    case '2': segunda.mostrarInfo("Venus", "Radio: 6,051.8 km\nÓrbita: 108.2 millones km\nPeriodo orbital: 224.70 días\nLunas: 0"); break;
    case '3': segunda.mostrarInfo("Tierra", "Radio: 6,371 km\nÓrbita: 149.6 millones km\nPeriodo orbital: 365.26 días\nLunas: 1"); break;
    case '4': segunda.mostrarInfo("Marte", "Radio: 3,389.5 km\nÓrbita: 227.9 millones km\nPeriodo orbital: 686.98 días\nLunas: 2"); break;
    case '5': segunda.mostrarInfo("Júpiter", "Radio: 69,911 km\nÓrbita: 778.3 millones km\nPeriodo orbital: 4331.60 días\nLunas: 95"); break;
    case '6': segunda.mostrarInfo("Saturno", "Radio: 58,232 km\nÓrbita: 1,433 millones km\nPeriodo orbital: 10759.0 días\nLunas: 274"); break;
    case '7': segunda.mostrarInfo("Urano", "Radio: 25,362 km\nÓrbita: 2,870 millones km\nPeriodo orbital: 30687.0 días\nLunas: 28"); break;
    case '8': segunda.mostrarInfo("Neptuno", "Radio: 24,622 km\nÓrbita: 4,498 millones km\nPeriodo orbital: 60190.0 días\nLunas: 16"); break;
    case '9': segunda.mostrarInfo("Plutón", "Radio: 1,188.3 km\nÓrbita: 5,906 millones km\nPeriodo orbital: 90560.0 días\nLunas: 5"); break;
  }
// Asigna el valor de las teclas para cada planeta, de manera que cargue su infromación e la segunda ventana
}
