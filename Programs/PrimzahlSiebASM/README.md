# Primzahlsieb

## Konzept

### Zahlenmenge

Wir wollen alle Primzahlen von 2, 1000 (oder n) berechnen.
Dafür können wir direkt zwei Optimierungen vornehmen.
1. Alle Primzahlen außer 2 sind ungerade. Division durch 2 ist ein einfacher Bitshift.
   Wir reduzieren die zu vergleichenden Zahlen auf n/2.
2. Die Anzahl der zu vergleichenden Zahlen kann auf sqrt(n) reduziert werden.
   Grund hierfür ist eine einfache Überlegung.
   Lasse $A,B = sqrt(n)$. Dann gilt $A * B = n A,B > 0 && <= n && A == B$.
   Unser Ergebnis kann sich natürlich auch anderweitig zusammensetzen.
   Beispielsweise $0.5*A * 2*B = n$. Da die Multiplikation kommutativ ist,
   brauchen wir hier nur eine dieser Kombinationen prüfen. Den größten Wert den wir für
   A vergleichen müssen ist also sqrt(n).

### Vergleichoperationen

Wir prüfen ob die Zahl kleiner als 4 ist.
Wenn sie größer als 1 ist geben wir Wahr an.
Ist die Zahl nicht 2 und gerade geben wir falsch zurück. (Wenn letztes Bit 0 ist)
Für Zahlen die durch drei teilbar sind können wir die Zahl der geraden einer bits und die der
ungeraden einer bits von einander abziehen. Ist die erhaltene Zahl durch drei teilbar so ist die
Ursprüngliche ebenfalls durch drei teilbar.
Wenn wir dies in einer Schleife definieren erhalten wir das Ergebnis für n % 3 == 0.

```c
#include <stdio.h>
#define LIMIT 1000
#define PRIME_LIMIT 200

int main() {
   int[] sieb = int[LIMIT];
   int[] primes = int[PRIME_LIMIT];
   // This would be the same optimization as we did in asm.
   // The benefit there is that we do not need to create this loop there as we use the bit pattern
   // to our advantage.
   for (int i = 0; i < LIMIT; i++) {
      sieb[i] = (i % 2 == 0) ? 0 : 1;
   }
   sieb[0] = 0;
   sieb[1] = 0;
   sieb[2] = 1;
   int p = 2;
   int vielfaches;
   while ((vielfaches = p * p) <= LIMIT) {
      if (sieb[p] == 1) {
         // We could not save here as p never reaches more than index 100.
         // Technically we could save all below 101 here.
         // However that is quite cumbersome.
         while (vielfaches <= LIMIT) {
            sieb[vielfaches] = 0;
            vielfaches += p;
         }
      }
      p++;
   }

   int prime_count = 0;
   for (int i = 0; i < LIMIT; i++) {
      if (sieb[i] == 1) {
         primes[prime_count++] = i;
         // Technically we want to check if PRIME_LIMIT is hit, too.
         // Here we don't because we know that the total prime count is 168 and dynamic allocation
         // of memory was not discussed in the lecture this far.
         printf("The number %d is a prime number.\n", i);
      }
   }
   return 0;
}
```
