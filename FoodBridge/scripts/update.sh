
#!/bin/bash

file="$1"
id="$2"
old="$3"
new="$4"

if grep -q "^$id|.*|$old$" "$file"
then

    sed -i "/^$id|/s/|$old$/|$new/" "$file"

    echo "Record Updated Successfully!"

else

    echo "Record Not Found or Status Mismatch!"

fi
```