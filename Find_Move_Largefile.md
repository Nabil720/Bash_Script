# Find Large File in a Directory and Move Other Directory



```bash
#!/bin/bash

SOURCE_DIR="/home/technonext/Videos"

DEST_DIR="/home/technonext/backup/large_file"

mkdir -p "$DEST_DIR"

find "$SOURCE_DIR" -type f -size +100M -exec mv {} "$DEST_DIR" \;
```