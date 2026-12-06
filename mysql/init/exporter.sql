-- Create a minimal-privilege user for mysqld_exporter (optional, recommended for production)
CREATE USER IF NOT EXISTS 'exporter'@'%' IDENTIFIED BY 'Strong_Exporter_Pass';
GRANT PROCESS, REPLICATION CLIENT, SELECT ON *.* TO 'exporter'@'%';
FLUSH PRIVILEGES;
-- After first init, change mysqld-exporter DATA_SOURCE_NAME to exporter:Strong_Exporter_Pass@(mysql:3306)/
