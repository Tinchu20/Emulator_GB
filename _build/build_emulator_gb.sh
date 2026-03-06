#!/bin/bash

function all()
{
    make all
}

function clean()
{
    make clean
}

function run()
{
    make run
}

case "$1" in
    all)    all             ;;
    clean)  clean           ;;
    run)    run             ;;
    *)      clean; all; run ;;
esac
