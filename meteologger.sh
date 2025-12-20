#!/bin/bash

export PYTHONPATH=/home/dietpi/meteologger/packages/

/usr/bin/python3 /home/dietpi/meteologger/packages/sievlla_stationlogger/stationlogger.py /home/dietpi/meteologger/stationlogger.ini

/usr/local/bin/loggertodb /home/dietpi/meteologger/loggertodb.ini
