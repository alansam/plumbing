#!/usr/bin/env bash

main() {
  echo "cat ../data/notes.txt"
  cat ../data/notes.txt
  echo -e '\n'

  echo "sed 's/cat/dog/'"
  sed 's/cat/dog/' ../data/notes.txt
  echo -e '\n'

  echo "sed 's/cat/dog/g'"
  sed 's/cat/dog/g' ../data/notes.txt
  echo -e '\n'

  echo "sed 's/cat/dog/gI'"
  sed 's/cat/dog/gI' ../data/notes.txt
  echo -e '\n'

  echo "sed 's/[Cc]at/dog/g'"
  sed 's/[Cc]at/dog/g' ../data/notes.txt
  echo -e '\n'

  #sed -i.cpy 's/[Cc]at/dog/g' ../data/notes.txt

  echo "sed '/dogs/d'"
  sed '/dogs/d' ../data/notes.txt
  echo -e '\n'

  echo "sed 's/[Cc]at/dog/g'"
  sed 's/[Cc]at/dog/g' ../data/notes.txt
  echo -e '\n'

  echo "sed '4s/[Cc]at/dog/g'"
  sed '4s/[Cc]at/dog/g' ../data/notes.txt
  echo -e '\n'

  echo "sed -n '2,4p'"
  sed -n '2,4p' ../data/notes.txt
  echo -e '\n'

  echo "sed -n '/dog/p'"
  sed -n '/dog/p' ../data/notes.txt
  echo -e '\n'

  echo "sed -n '1,\$p'"
  sed -n '1,$p' ../data/notes.txt
  echo -e '\n'

  echo "sed 's@cat@dog@g'"
  sed 's@cat@dog@g' ../data/notes.txt
  echo -e '\n'

  echo "sed 's~cat~dog~g'"
  sed 's~cat~dog~g' ../data/notes.txt
  echo -e '\n'
}

main $@

