class SegundaVentana extends PApplet {
  String titulo = "Planeta";
  String info = "Presiona una tecla del 1 al 9 \n en la ventana principal.";
//Texto que se va a mostrar 

  public void settings() {
    size(250, 150);
  }
  //Tamaño de la ventana

  public void setup() {
    background(100); 
    textAlign(LEFT, TOP);
    textSize(16);
    // Editar la forma en la que se muestra la información
    
  surface.setAlwaysOnTop(true);
  }
  // Forzar que la ventana esté siempre al frente

  public void draw() {
    background(100); 
    fill(255);   
    text(titulo, 20, 20);
    text(info, 20, 50);
  }
  // Dibujar la ventana

  public void mostrarInfo(String nombre, String datos) {
    titulo = nombre;
    info = datos;
  }
}
