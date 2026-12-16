#!/bin/bash

export PYTHONPATH=/home/dietpi/meteologger/packages/

PY=/home/dietpi/meteologger/venv/bin/python

is_time_synced() {
    "$PY" -c 'import ctypes,sys
b=ctypes.create_string_buffer(512)
r=ctypes.CDLL(None, use_errno=True).adjtimex(b)
sys.exit(0 if 0 <= r < 5 else 1)'
}

if is_time_synced; then
        echo "Time is synchronized - checking station time"
        "$PY" /home/dietpi/meteologger/packages/sievlla_stationlogger/checktime.py --settime True
fi


"$PY" /home/dietpi/meteologger/packages/sievlla_stationlogger/stationlogger.py /home/dietpi/meteologger/stationlogger.ini

"$PY" /home/dietpi/meteologger/packages/simplelogger/cli.py /home/dietpi/meteologger/loggertodb.ini

