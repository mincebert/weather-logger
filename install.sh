# install.sh


# various additional packages:
#
# * postgresql - database server and client utilities
# * libglib2.0-dev - development libraries for Bluetooth modules

for pkg in postgresql libglib2.0-dev; do
  sudo apt install -y $pkg
done


# create virtual environment for Python and install modules

python3 -m venv ~/.virtualenvs/weather
. ~/.virtualenvs/weather/bin/activate

for pypkg in psycopg btleWeatherStation; do
  pip3 install $pypkg
done


cat <<EOF -
you also need to:

1. create the database:

   $ sudo -u postgres psql
   postgres=# \i database/postgres.sql

   $ psql -h localhost weather weather_admin
   weather=> \i database/weather.sql

2. populate the 'location' and 'sensor-location' tables

3. copy weather-log to ~/bin

4. install the crontab
EOF
