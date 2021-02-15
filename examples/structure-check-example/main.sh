#!/bin/bash

# Turn History Expansion off -> causes error with !
set +o histexpand

submission="submission"
content=$(cat $2)


# Helper functions

fb_failed() {
  echo -e $1
  exit 1
}

fb_exit_if_failed() {
  if test $1 -ne 0
  then
    fb_failed "$2"
  fi
}

fb_check_file() {
  if test $(find $submission -wholename $submission/$1 | wc -c) -gt 0
  then
    return 0
  fi

  return 1
}


# Check if config file exsist

if [[ ! -f $3 ]]; then
  fb_failed "Ungültige Konfiguration. Bitte wenden Sie sich an den Ersteller der Aufgabe."
fi


# install git

apk add --update git &> /dev/null


# Clone git repo

git_error=$(git clone $content $submission 2>&1 >/dev/null) 

fb_exit_if_failed $? "Klonen des Repositorys fehlgeschlagen: \n$git_error"


# Check files

while IFS='' read -r line || [[ -n "$line" ]]; do
  set +f;
  file_name="${line//\!}"
  set -f;

  # If line starts with # -> skip
  if [[ $line == \#* ]]; then
    continue
  fi

  fb_check_file $file_name
  res=$?

  if [[ $line == !* ]]; then
    # If line starts with ! -> file should not be present
    if test $res -eq 0
    then 
      fb_failed "'$file_name' sollte nicht vorhanden sein"
    fi
  else
    # file should be present
    if  test $res -eq 1 
    then 
      fb_failed "'$file_name' sollte vorhanden sein"
    fi
  fi
done <$3

echo "OK"

# Reset History Expansion
set -o histexpand