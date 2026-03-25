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
