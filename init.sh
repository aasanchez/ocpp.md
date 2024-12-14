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

rm "$file_name"

rm -rf img
mkdir img
directory="plantuml"
json_files=$(find "$directory" -type f -name "*.plantuml")

for file in $json_files; do
  # Extract the directory path and filename without extension
  file_dir=$(dirname "$file")
  base_name=$(basename "$file" .plantuml)
  docker run --rm -v "$(pwd):/work" plantuml/plantuml -tsvg -o "/work/$file_dir" "/work/$file"
  mv "$file_dir/$base_name.svg" "img/$base_name.svg"
done


# # Directory containing JSON files
# JSON_DIR="spec.d/schemas/json"

# # Loop through all JSON files in the directory
# for file in "$JSON_DIR"/*.json; do
#   if [ -f "$file" ]; then
#     echo "Formatting $file..."
#     # Use jq to format the JSON file and overwrite it
#     jq . "$file" > "$file.tmp" && mv "$file.tmp" "$file"
#   else
#     echo "No JSON files found in $JSON_DIR"
#   fi
# done