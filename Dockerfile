# Usar a imagem oficial do Python como base
FROM python:3.12-slim

# Define o diretório de trabalho dentro do container
WORKDIR /app

RUN apt-get update -y
RUN apt-get install python3-dev default-libmysqlclient-dev build-essential pkg-config -y

# Copia o arquivo de requisitos para o diretório de trabalho
COPY requirements.txt .

# Instala as dependências do projeto
RUN pip install --no-cache-dir -r requirements.txt

# Copia o código do projeto para o diretório de trabalho
COPY . .

# Define a variável de ambiente para que o Django use as configurações de produção
ENV DJANGO_SETTINGS_MODULE=config.settings
# RUN python manage.py collectstatic --noinput

# Expor a porta que a aplicação vai rodar
EXPOSE 8000

# Comando para iniciar o servidor Django

CMD ["gunicorn", "config.wsgi:application", "--bind", "0.0.0.0:8000"]
