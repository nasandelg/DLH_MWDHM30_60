#!/bin/sh

for z in *.zip; do
  export f=${z::-9}
  unzip -n "$z"
  chmod +x ./$f*/$f*.sh
  echo ---running_script---
  ./$f*/$f*.sh;
  echo ---job_is_done---
done
