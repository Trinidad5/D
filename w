package noseee;

public class DijkstraGrafo {
	// Programa en Java que calcula las distancias mínimas
	// entre nodos de un grafo usando el algoritmo de Dijkstra
	// El grafo es el de la Imagen 1 (V1, V2, V3, V4, V5, V6)


	    public static void main(String[] args) {

	        // n representa la cantidad de nodos o vértices del grafo
	        // En nuestro caso el grafo tiene 6 nodos: V1, V2, V3, V4, V5 y V6
	        int n = 6;

	        // INF representa "infinito"
	        // Se usa cuando dos nodos no tienen conexión directa
	        int INF = 9999;

	        // Esta matriz representa el grafo
	        // Cada fila representa un nodo
	        // Cada columna representa la conexión con otro nodo
	        // El número es el peso o costo del camino

	        // Ejemplo:
	        // grafo[0][1] = 7 significa que de V1 a V2 cuesta 7

	        int grafo[][] = {

	                {0,7,INF,2,INF,2},   // conexiones del nodo V1
	                {7,0,4,4,1,1},       // conexiones del nodo V2
	                {INF,4,0,INF,3,2},   // conexiones del nodo V3
	                {2,4,INF,0,INF,INF}, // conexiones del nodo V4
	                {INF,1,3,INF,0,INF}, // conexiones del nodo V5
	                {2,1,2,INF,INF,0}    // conexiones del nodo V6
	        };

	        // Este arreglo guardará la distancia mínima
	        // desde el nodo inicial hacia cada nodo
	        int distancia[] = new int[n];

	        // Este arreglo sirve para saber qué nodos ya fueron visitados
	        // en el algoritmo
	        boolean visitado[] = new boolean[n];

	        // Inicializamos todos los nodos
	        for(int i = 0; i < n; i++)
	        {
	            // Al inicio todas las distancias se consideran infinitas
	            // porque todavía no sabemos el camino más corto
	            distancia[i] = INF;

	            // También marcamos todos los nodos como no visitados
	            visitado[i] = false;
	        }

	        // Elegimos el nodo inicial
	        // En este caso es V1, que en la matriz corresponde a la posición 0
	        // La distancia desde V1 hacia sí mismo es 0
	        distancia[0] = 0;

	        // Este ciclo ejecuta el algoritmo de Dijkstra
	        // Se repetirá varias veces para ir encontrando los caminos mínimos
	        for(int i = 0; i < n; i++)
	        {
	            // menor guardará la distancia más pequeña encontrada
	            int menor = INF;

	            // nodo guardará el índice del nodo con menor distancia
	            int nodo = -1;

	            // Buscamos el nodo con la menor distancia
	            // que todavía no haya sido visitado
	            for(int j = 0; j < n; j++)
	            {
	                if(!visitado[j] && distancia[j] < menor)
	                {
	                    menor = distancia[j];
	                    nodo = j;
	                }
	            }

	            // Marcamos ese nodo como visitado
	            // Esto significa que ya analizamos sus caminos
	            visitado[nodo] = true;

	            // Ahora revisamos todos los nodos vecinos
	            // para ver si existe un camino más corto pasando por este nodo
	            for(int j = 0; j < n; j++)
	            {
	                // Si hay conexión entre los nodos
	                if(grafo[nodo][j] != INF)
	                {
	                    // Calculamos una posible nueva distancia
	                    // sumando la distancia actual más el costo del camino
	                    int nueva = distancia[nodo] + grafo[nodo][j];

	                    // Si la nueva distancia es menor
	                    // significa que encontramos un camino más corto
	                    if(nueva < distancia[j])
	                    {
	                        // Actualizamos la distancia mínima
	                        distancia[j] = nueva;
	                    }
	                }
	            }
	        }

	        // Al terminar el algoritmo mostramos los resultados
	        // que son las distancias mínimas desde V1 hacia todos los nodos
	        System.out.println("Distancias minimas desde V1:");

	        for(int i = 0; i < n; i++)
	        {
	            // (i+1) se usa para mostrar los nodos como V1, V2, V3...
	            System.out.println("V1 -> V" + (i+1) + " = " + distancia[i]);
	        }

	    }
	}
