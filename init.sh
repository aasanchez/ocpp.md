#!/usr/bin/env bash

expected_checksum="0e96ee023407ba4779f7851f8cf3d2fb"
file_name="OCPP_1.6_documentation_2019_12-2.zip"

rm -rf spec.d
rm -rf "$file_name"

if [ ! -f "$file_name" ]; then
  curl -s -o $file_name https://openchargealliance.org/wp-content/uploads/2023/11/OCPP_1.6_documentation_2019_12-2.zip
fi

calculated_checksum=$(md5sum "$file_name" | awk '{ print $1 }')

if [ "$calculated_checksum" != "$expected_checksum" ]; then
  echo "Something change in the OCPP oficial Documentation"
  exit 0
fi

unzip -o "$file_name"
mv OCPP_1.6_documentation_2019_12 spec.d

directory="spec.d/schemas/json"
json_files=$(find "$directory" -type f -name "*.json")
for file in $json_files; do
  jq '.' "$file" > "$file.tmp" && mv "$file.tmp" "$file"
done

rm "$file_name"

rm -rf img
mkdir img
directory="plantuml"
json_files=$(find "$directory" -type f -name "*.plantuml")

for file in $json_files; do
  # Extract the directory path and filename without extension
  file_dir=$(dirname "$file")
  base_name=$(basename "$file" .plantuml)

  # Run PlantUML Docker container with specified output file location
  docker run --rm -v "$(pwd):/work" plantuml/plantuml -tsvg -o "/work/$file_dir" "/work/$file"

  # If you want to specify a custom name for the SVG, you can rename the file after generation
  mv "$file_dir/$base_name.svg" "img/$base_name.svg"
done
