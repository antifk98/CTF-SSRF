#! /bin/bash
echo $RANDOM | md5sum  | awk '{print "unai{"$1"}"}' > flag/flag.txt

if [ -e dockername.txt ]; then

	NAME=`cat dockername.txt`;

else

	NAME="imagen-template-system";

fi;

docker compose -p $NAME up -d
