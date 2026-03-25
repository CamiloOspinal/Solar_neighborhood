# !/bin/bash
# Anunciamos el inicio del proceso
echo "1. Consultando VizieR TAP mediante ADQL..."

# Guardamos la consulta pura.
ADQL="SELECT Source, Plx, Gmag FROM \"I/355/gaiadr3\" WHERE Plx > 50"

# Reemplazamos los espacios por '+' usando 'sed' para que la URL no se rompa en internet
URL_ADQL=$(echo $ADQL | sed 's/ /+/g')
# Definimos el Endpoint base de VizieR
TAP_URL="https://tapvizier.cds.unistra.fr/TAPVizieR/tap/sync?request=doQuery&lang=ADQL&format=csv&query="

# Ejecutamos wget combinando el Endpoint y la consulta codificada
wget -q -O solar_neighborhood.csv "$TAP_URL$URL_ADQL"
echo "Descarga finalizada: solar_neighborhood.csv"

echo "2. Generando script de visualización en Python..."
# Usamos el comando 'cat' para escribir un archivo de Python directamente desde la consola
cat << 'EOF' > graficar_mapa.py
import pandas as pd
import matplotlib.pyplot as plt
import seaborn as sns

# Cargamos el CSV recién descargado
df = pd.read_csv('solar_neighborhood.csv')

df['dist'] = 1000/df['Plx']

plt.figure(figsize=(8,8))
plt.style.use('dark_background')
# El tamaño del punto (s) será inversamente proporcional a la magnitud (más brillante = más grande)
sns.histplot(data=df, x='dist')

# Convención astronómica: Invertir el eje de Ascensión Recta
plt.gca().invert_xaxis()
plt.title('Mapa Vecindario Solar')
plt.xlabel('Distancia (pc)')
plt.ylabel('Frecuencia')
plt.savefig('h_solarneighborhood.png')
print("Imagen h_solarneighborhood.png generada.")
EOF

echo "3. Ejecutando Python..."
# Ejecutamos el script que acabamos de crear
python3 graficar_mapa.py

echo "4. Guardando en Control de Versiones..."
# Inicializamos el repositorio
git init
# Ignoramos el CSV crudo para no saturar GitHub
echo "solar_neighborhood.csv" > .gitignore
git add *
# Guardamos la versión
git commit -m "Pipeline automático: Solar Neighborhood histogram"
echo "¡Proceso 100% reproducible completado!"
