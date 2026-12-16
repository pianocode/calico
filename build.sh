#!/usr/bin/env bash

cd templates
for folder in */
	do folder=${folder%/}
	echo "$folder"
	rm -rf "$folder"/patches
	mkdir "$folder"/patches
	cp ../engine/{calico,ink}.js "$folder"/
	cp -r ../engine/patches/* "$folder"/patches
	mkdir -p ../release
	rm -f ../release/"$folder".zip
	zip -r ../release/"$folder" "$folder"/*
done
