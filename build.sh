#!/bin/bash
mkdir -p output
rm output/* 2>/dev/null

UUID=$(LC_ALL=C tr -dc 'a-zA-Z0-9' < /dev/urandom | head -c 16)

if [ -z $1 ] ; then
    echo -n "Enter the channel ID: "
    read CHANID
else
    CHANID=$1
fi

if [ -z $2 ] ; then 
    echo -n "Enter the Slack OAuth Access Token: "
    read TOKEN
else 
    TOKEN=$2
fi

if [ -z $3 ] ; then
    PROXY=""
else
    PROXY=$3
fi

echo "The bot ID is $UUID"
ARGS="-X 'main.UUID=$UUID' -X 'main.CHANID=$CHANID' -X 'main.SLACKTOKEN=$TOKEN' -X 'main.PROXYURL=$PROXY'"

echo "Compiling..."
env GOOS=linux GOARCH=amd64 go build -ldflags "-s -w $ARGS" -o output/lin_implant.bin implant.go
env GOOS=windows GOARCH=amd64 go build -ldflags "-s -w $ARGS" -o output/win_implant.exe implant.go
env GOOS=darwin GOARCH=arm64 go build -ldflags "-s -w $ARGS" -o output/mac_arm64_implant implant.go
