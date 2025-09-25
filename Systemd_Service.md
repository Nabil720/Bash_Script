# Bash Script and Systemd Service Documentation

---

## 1. Bash Script (`test4.sh`)

This script prints numbers from 1 to 5.

```bash
#!/bin/bash

for i in {1..5}
do
  echo "The number: $i"
done
```
Make sure to give execute permissions to the script before running it:
```bash
chmod +x test4.sh
```  
#Systemd Service Unit File (test4.service)
/etc/systemd/system/test4.service
```
[Unit]
Description=Test4 Script Service
After=network.target

[Service]
ExecStart=/bin/bash /home/technonext/Task/test4.sh

[Install]
WantedBy=multi-user.target
```

```
sudo systemctl daemon-reload
sudo systemctl start test4.service
sudo systemctl enable test4.service
```

tail -f /var/log/myapp/my_app.log
