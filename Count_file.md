# Count .sh/any file in a Directory


```bash
#!/bin/bash

read -p "Enter Path: " DIR

if [ ! -d "$DIR" ]; then
    echo "There is no Directory"
    exit 1
fi

Count=$(find "$DIR" -type f -name "*.sh" | wc -l )

echo "$DIR have totla "$Count" .sh file"
```