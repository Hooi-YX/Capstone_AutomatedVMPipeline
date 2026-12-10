#!/bin/bash

cd /iso

python3 -m http.server -b 10.0.50.1 8080
