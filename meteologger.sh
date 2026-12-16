#!/bin/bash

export PYTHONPATH=/home/dietpi/meteologger/packages/

if [ -f /run/systemd/timesync/synchronized ]; then
        echo "Time is synchronized - checking station time"
        /home/dietpi/meteologger/venv/bin/python /home/dietpi/meteologger/packages/sievlla_stationlogger/checktime.py --settime True
fi

/home/dietpi/meteologger/venv/bin/python /home/dietpi/meteologger/packages/sievlla_stationlogger/stationlogger.py /home/dietpi/meteologger/stationlogger.ini

/home/dietpi/meteologger/venv/bin/python /home/dietpi/meteologger/packages/simplelogger/cli.py /home/dietpi/meteologger/loggertodb.ini
