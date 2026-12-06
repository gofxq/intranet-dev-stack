# Run as Administrator if needed
netsh advfirewall firewall add rule name="Docker DBs & Monitoring" dir=in action=allow protocol=TCP localport=6379,3306,5432,8080,8082,8083,9090,9093,3000,9104,9187,9121
