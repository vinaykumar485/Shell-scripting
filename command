1. Disk Usage
"$(df -h | awk 'NR==2 {PRINT $5}' | tr -d '%')"

2. Memory Usage
free | awk 'NR==2 {printf "%.0f", $3/$2 *100}'

3. Which is Using Memory / Disk Space
du -sh /*

4. CPU Usage
top -bn1 | grep "Cpu(s)" | awk '{print $8}'

5. Check Service Active
systemctl is-active --quiet $service



CPU Troubleshooting
Find top CPU-consuming processes
	ps aux --sort=-%cpu | head -n

Get PID
	ps aux --sort=-%cpu | awk '{print $2}'
Check the process using PID
	ps -p <pid> -f
Check service
	sudo systemctl status <service-name>
Start service
	sudo systemctl start <service-name>
Restart service
	sudo systemctl restart <service-name>


Memory Troubleshooting
Find top memory-consuming processes
	ps aux --sort=-%memory | head -n
Get PID
	ps aux --sort=-%memory | awk '{print $5}'
Check the process using PID
	ps -p <pid> -f
Check service
	sudo systemctl status <service-name>
Start service
	sudo systemctl start <service-name>
Restart service
	sudo systemctl restart <service-name>


Disk Troubleshooting
Check disk utilization
	df -h
Find directories using disk space
	du -sh /*
Check log directory usage
	du -sh /var/log/*
