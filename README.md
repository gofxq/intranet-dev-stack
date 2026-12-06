# Intranet Stack (Redis / MySQL / Postgres + Monitoring)

适用于 **Windows（Docker Desktop）**，默认监听宿主机所有网卡；局域网其他主机可通过 **your_hostname:<端口>** 访问。

## 包含内容
- 数据库：Redis、MySQL 8、Postgres 16
- 管理界面：phpMyAdmin、pgAdmin
- 监控与告警：cAdvisor、Prometheus、Alertmanager、Grafana
- Exporters：Redis / MySQL / Postgres Exporter

## 使用
1. **安装 Docker Desktop**（WSL2 后端）。
2. 在本目录创建并填写 `.env`（可参考 `.env.example`）。
3. PowerShell 进入目录：
   ```powershell
   docker compose up -d
   ```
4. **Windows 防火墙放行端口**（一次性）：
   ```powershell
   netsh advfirewall firewall add rule name="Docker DBs & Monitoring" dir=in action=allow protocol=TCP localport=6379,3306,5432,8080,8082,8083,9090,9093,3000,9104,9187,9121
   ```

## 访问
- Redis：`your_hostname:6379`（密码见 `.env`）
- MySQL：`your_hostname:3306`
- Postgres：`your_hostname:5432`
- phpMyAdmin：`http://your_hostname:8082`
- pgAdmin：`http://your_hostname:8083`
- cAdvisor：`http://your_hostname:8080`
- Prometheus：`http://your_hostname:9090`
- Alertmanager：`http://your_hostname:9093`
- Grafana：`http://your_hostname:3000`（默认未创建仪表盘，可在 Dashboards 市场导入社区模板）

## 提示
- 示例密码务必修改为强口令；如需限制仅内网访问，请在 **Windows 防火墙** 中按网段设置规则。
- `cadvisor` 在 Windows/WSL2 下部分宿主指标可能受限，但容器指标正常。
- MySQL Exporter 建议使用 `mysql/init/exporter.sql` 建立最小权限帐号，首次启动后再切换 Exporter 的 `DATA_SOURCE_NAME`。

