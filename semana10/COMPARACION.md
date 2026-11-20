# Comparacion: Bash vs PowerShell 7

## 1. Lineas de cada version
- `analizar-logs.sh` (Bash): 22 lineas.
- `analizar-datos.ps1` (PowerShell): 52 lineas. 

## 2. Que resultado mas simple en PowerShell y por que?
filtrar por campos numericos y agrupar por nombre de propiedad. por ejemplo, `Where-Object { $_.Estado -eq 500 }`
evalua el codigo HTTP como entero sin confundirlo con los bytes, y `Group-Object -property Estado` agrupa directo sin usar `tr` ni `uniq`.

## 3. Que resultado mas simple en bash y por que?
contar frecuencias en texto plano en una sola linea. por ejemplo, `cut -d' ' -f1 "$ARCHIVO" | sort |uniq -c | sort -nr | head -n 5` saca el top de IPs directo sin crear objetos previos.

## 4. si hubiera que mantener este script tres anos, cual elegiria?
eso depende:
- **PowerShell** si se agregaran mas campos o filtros, porque usar propiedades (`$_.Estado`, `$_.Bytes`) evita que el script se rompa si cambia el formato
- **Bash** si hay que procesar logs de millones de lineas rapido y con poca memoria, porque el texto plano no instancia objetos por cada linea.


