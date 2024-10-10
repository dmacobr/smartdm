# SmartDM

## Stack

- The apps are created with Django-admin version 5.0.2, with python version 3.10
- The database is Postgis

## Running locally

1. Get Python 3.12
      1. Install python from (https://www.python.org/downloads/release/python-3127/)
      2. Create virtualenv `<python path>\pyhon -m venv env`
      3. Install dependencies `pip install -r requirements.txt`
      4. Create database `python manage.py migrate`      
      6. Run application `python manage.py runserver`
         
## Running with Docker

1. Get Docker running
   1. Install docker cli from (https://www.docker.com/)
   1. Inside project folder run `docker-compose up`

_At this point the project should be running at (http://localhost:8000)_

2. Configure containers environment

   1. Run `docker-compose up -d --build ` (this command will mount the container image)
   1. Run `docker-compose exec web python manage.py migrate`
   1. Run `docker-compose exec web python manage.py createsuperuser --username=admin --email=admin@email.com.br`

3. Running application

   1. Run `docker-compose up`


## Running tests

1. First of all, put the container image up with `docker-compose up -d`

   1. Run tests with: `docker-compose exec web python manage.py test`
      (The flag -m is needed for fixture modularization)


## Tips and tricks

To install locally dependencies run

```bash
poetry install
```
