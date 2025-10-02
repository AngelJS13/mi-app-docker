# Imagen base de Node
FROM node:18

# Crear directorio de la aplicación
WORKDIR /app

# Copiar dependencias primero
COPY package.json yarn.lock ./

# Instalar dependencias
RUN yarn install

# Copiar el resto de los archivos
COPY . .

# Exponer el puerto
EXPOSE 3000

# Comando de inicio
CMD ["yarn", "start"]
