Algoritmo Menu_metodosvectores
		Definir opcion Como Entero
		Repetir
			Escribir ""
			Escribir "===== MENU DE ORDENAMIENTO DE VECTORES ====="
			Escribir "1. Metodo Burbuja"
			Escribir "2. Metodo Insercion"
			Escribir "3. Metodo Seleccion"
			Escribir "4. Metodo QuickSort"
			Escribir "5. Metodo MergeSort"
			Escribir "6. Salir"
			Escribir "Seleccione una opcion:"
			Leer opcion
			
			Segun opcion Hacer
				1:Burbuja
				2:Insercion
				3:Seleccion
				4:QuickSort_Vector
				5:MergeSort_Vector
					Escribir "Saliendo del programa..."
				De Otro Modo:
					Escribir "Opcion no valida. Intente de nuevo."
			FinSegun
		Hasta Que opcion = 6
FinAlgoritmo


//---------------------------------------------------------
// 1?? MÉTODO BURBUJA
SubProceso Burbuja
    Definir n, i, j, temp Como Entero
    Escribir "Ingrese el tamaño del arreglo:"
    Leer n
    Dimension A[n]
    Para i <- 1 Hasta n
        Escribir "Ingrese elemento ", i
        Leer A[i]
    FinPara
    
    Para i <- 1 Hasta n-1
        Para j <- 1 Hasta n-i
            Si A[j] > A[j+1] Entonces
                temp <- A[j]
                A[j] <- A[j+1]
                A[j+1] <- temp
            FinSi
        FinPara
    FinPara
    
    Escribir "Arreglo ordenado:"
    Para i <- 1 Hasta n
        Escribir A[i]
    FinPara
FinSubProceso


//---------------------------------------------------------
// 2?? MÉTODO INSERCIÓN
SubProceso Insercion
    Definir n, i, j, clave Como Entero
    Escribir "Ingrese tamaño del arreglo:"
    Leer n
    Dimension A[n]
    
    Para i <- 1 Hasta n
        Escribir "Ingrese elemento ", i
        Leer A[i]
    FinPara
    
    Para i <- 2 Hasta n
        clave <- A[i]
        j <- i - 1
        Mientras j > 0 Y A[j] > clave
            A[j+1] <- A[j]
            j <- j - 1
        FinMientras
        A[j+1] <- clave
    FinPara
    
    Escribir "Arreglo ordenado:"
    Para i <- 1 Hasta n
        Escribir A[i]
    FinPara
FinSubProceso


//---------------------------------------------------------
// 3?? MÉTODO SELECCIÓN
SubProceso Seleccion
    Definir n, i, j, min, temp Como Entero
    Escribir "Ingrese tamaño del arreglo:"
    Leer n
    Dimension A[n]
    
    Para i <- 1 Hasta n
        Escribir "Ingrese elemento ", i
        Leer A[i]
    FinPara
    
    Para i <- 1 Hasta n-1
        min <- i
        Para j <- i+1 Hasta n
            Si A[j] < A[min] Entonces
                min <- j
            FinSi
        FinPara
        Si min <> i Entonces
            temp <- A[i]
            A[i] <- A[min]
            A[min] <- temp
        FinSi
    FinPara
    
    Escribir "Arreglo ordenado:"
    Para i <- 1 Hasta n
        Escribir A[i]
    FinPara
FinSubProceso


//---------------------------------------------------------
// 4?? MÉTODO QUICKSORT
SubProceso QuickSort_Vector
    Definir n, i Como Entero
    Escribir "Ingrese el tamaño del vector:"
    Leer n
    Dimension V[n]
    Para i <- 1 Hasta n
        Escribir "Ingrese el elemento ", i, ":"
        Leer V[i]
    FinPara
    Escribir ""
    Escribir "Vector original:"
    Para i <- 1 Hasta n
        Escribir Sin Saltar V[i], " "
    FinPara
	
    QuickSort(V, 1, n)
	
    Escribir ""
    Escribir "Vector ordenado (ascendente):"
    Para i <- 1 Hasta n
        Escribir Sin Saltar V[i], " "
    FinPara
    Escribir ""
FinSubProceso


SubProceso QuickSort(V Por Referencia, inicio, fi)
    Definir pivote, izq, der, temp Como Entero
    
    Si inicio < fi Entonces
        pivote <- V[inicio]
        izq <- inicio
        der <- fi
		
        Mientras izq < der
            Mientras (izq <= fi) Y (V[izq] <= pivote)
                izq <- izq + 1
            FinMientras
            Mientras (V[der] > pivote)
                der <- der - 1
            FinMientras
			
            Si izq < der Entonces
                temp <- V[izq]
                V[izq] <- V[der]
                V[der] <- temp
            FinSi
        FinMientras
		
        V[inicio] <- V[der]
        V[der] <- pivote
		
        QuickSort(V, inicio, der - 1)
        QuickSort(V, der + 1, fi)
    FinSi
FinSubProceso


//---------------------------------------------------------
// 5?? MÉTODO MERGESORT
SubProceso MergeSort_Vector
    Definir n, i Como Entero
    Escribir "Ingrese el tamaño del vector:"
    Leer n
    Dimension V[n]
	
    Para i <- 1 Hasta n
        Escribir "Ingrese el elemento ", i, ":"
        Leer V[i]
    FinPara
	
    Escribir ""
    Escribir "Vector original:"
    Para i <- 1 Hasta n
        Escribir Sin Saltar V[i], " "
    FinPara
    Escribir ""
	
    MergeSort(V, 1, n)
	
    Escribir ""
    Escribir "Vector ordenado (ascendente):"
    Para i <- 1 Hasta n
        Escribir Sin Saltar V[i], " "
    FinPara
    Escribir ""
FinSubProceso


SubProceso MergeSort(V Por Referencia, inicio, final)
    Si inicio < final Entonces
        medio <- Trunc((inicio + final) / 2)
        MergeSort(V, inicio, medio)
        MergeSort(V, medio + 1, final)
        Mezclar(V, inicio, medio, final)
    FinSi
FinSubProceso


SubProceso Mezclar(V Por Referencia, inicio, medio, final)
    Definir i, j, k, n1, n2 Como Entero
    n1 <- medio - inicio + 1
    n2 <- final - medio
    Dimension L[n1 + 1]
    Dimension R[n2 + 1]
	
    Para i <- 1 Hasta n1
        L[i] <- V[inicio + i - 1]
    FinPara
	
    Para j <- 1 Hasta n2
        R[j] <- V[medio + j]
    FinPara
	
    L[n1 + 1] <- 99999
    R[n2 + 1] <- 99999
	
    i <- 1
    j <- 1
	
    Para k <- inicio Hasta final
        Si L[i] <= R[j] Entonces
            V[k] <- L[i]
            i <- i + 1
        SiNo
            V[k] <- R[j]
            j <- j + 1
        FinSi
    FinPara
FinSubProceso

