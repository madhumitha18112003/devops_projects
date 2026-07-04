# run the script

sudo ./install.sh

# in install.sh file 

| tee -a "$LOGFILE"

where,

| => sends that output into next command instead of just showing it on screen

tee => writes output to both ) display in screen and also writes into logfile)

-a => append


# execute shell file

1. change the file mode chmod +x

2. bash install.sh or ./install.sh
