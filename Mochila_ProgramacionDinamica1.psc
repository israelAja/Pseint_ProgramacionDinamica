Algoritmo Mochila_ProgramacionDinamica
    
    Definir n, capacidad Como Entero
    Definir i, j Como Entero
    Definir incluir Como Entero
    
    Escribir "Ingrese la cantidad de objetos:"
    Leer n
    
    Escribir "Ingrese la capacidad de la mochila:"
    Leer capacidad
    
    Dimension pesos[n+1]
    Dimension valores[n+1]
    
    // Al estar en Base 1, aumentamos el tamaño a +2 para simular los índices 0
    Dimension dp[n+2, capacidad+2]
    
    Para i <- 1 Hasta n Hacer
        Escribir "Ingrese el peso del objeto ", i, ":"
        Leer pesos[i]
        Escribir "Ingrese el valor del objeto ", i, ":"
        Leer valores[i]	
    FinPara
    
    // Los bucles ahora van desde 0 hasta n/capacidad
    Para i <- 0 Hasta n Hacer
        Para j <- 0 Hasta capacidad Hacer
            
            // Usamos [i+1, j+1] para evitar el índice 0 en la matriz dp
            Si i = 0 O j = 0 Entonces
                dp[i+1, j+1] <- 0
            Sino
                Si pesos[i] <= j Entonces
                    // [i-1] se convierte en [i] dentro de dp debido al desfase de +1
                    incluir <- valores[i] + dp[i, j-pesos[i]+1]
                    
                    Si incluir > dp[i, j+1] Entonces
                        dp[i+1, j+1] <- incluir
                    Sino
                        dp[i+1, j+1] <- dp[i, j+1]
                    FinSi
                Sino
                    dp[i+1, j+1] <- dp[i, j+1]
                FinSi
            FinSi
            
        FinPara
    FinPara
    
    Escribir ""
    Escribir "==============================="
    Escribir "RESULTADO FINAL"
    Escribir "==============================="
    // El resultado final también se desplaza a +1
    Escribir "Valor máximo obtenido: ", dp[n+1, capacidad+1]
    
FinAlgoritmo






