
#block botnet risks firewall commands training


New-NetFirlewallRule -DisplayName "IRC Block inbound" -Direction inbound -Action Block -Protocol TCP -RemotePort "6660-6697,194,700,9999" -Profile Any
New-NetFirewallRule -DisplayName "IRC Block inbound" -Direction inbound -Action Block -Protocol TCP -RemotePort "6660-6697,194,700,9999" -Profile Any
New-NetFirewallRule -DisplayName "IRC Block inbound" -Direction inbound -Action Block -Protocol TCP -LocalPort "6660-6697,194,700,9999" -Profile Any
New-NetFirewallRule -DisplayName "IRC Block inbound" -Direction inbound -Action Block -Protocol TCP -LocalPort @("6660-6697,194,700,9999") -Profile Any
New-NetFirewallRule -DisplayName "IRC Block inbound" -Direction inbound -Action Block -Protocol TCP -LocalPort @("6660-6697","194","700","9999") -Profile Any
New-NetFirewallRule -DisplayName "SMTP Block inbound" -Direction inbound -Action Block -Protocol TCP -LocalPort 25 -Profile Any
New-NetFirewallRule -DisplayName "SMTP Block inbound" -Direction inbound -Action Block -Protocol TCP -LocalPort 25 -Profile Any
New-NetFirewallRule -DisplayName "p2p inbound  Block" -Direction Inbound -Action Block -Protocol -UDP -LocalPort @("6881-6889","1337","22143","4001") -Profile Any
New-NetFirewallRule -DisplayName "p2p inbound  Block" -Direction Inbound -Action Block -Protocol UDP -LocalPort @("6881-6889","1337","22143","4001") -Profile Any
New-NetFirewallRulle -DisplayName "Telnet inbound Block" -Direction Inbound -Action Block -Protocol TCP -LocalPort @("23","2323","5555") -Profile Any
New-NetFirewallRule -DisplayName "Telnet inbound Block" -Direction Inbound -Action Block -Protocol TCP -LocalPort @("23","2323","5555") -Profile Any
New-NetFirewallRule -DisplayName "Kaiji inbound Block" -Direction Inbound -Action Block -Protocol TCP -LocalPort @("24","10081","808","8080","8087","8888") -Profile Any
New-NetFirewallRule -DisplayName "IRC Block inbound" -Direction outbound -Action Block -Protocol TCP -RemotePort @("6660-6697,194,700,9999") -Profile Any
# === IRC ===
New-NetFirewallRule -DisplayName "Block-IRC-Out" -Direction Outbound -Action Block -Protocol TCP -RemotePort @("6660-6697","194","700","9999") -Profile Any
# === SMTP ===
New-NetFirewallRule -DisplayName "Block-SMTP-Out" -Direction Outbound -Action Block -Protocol TCP -RemotePort 25 -Profile Any
# === DoT ===
New-NetFirewallRule -DisplayName "Block-DoT-Out" -Direction Outbound -Action Block -Protocol TCP -RemotePort 853 -Profile Any
# === P2P / DHT ===
New-NetFirewallRule -DisplayName "Block-P2P-DHT-Out" -Direction Outbound -Action Block -Protocol UDP -RemotePort @("6881-6889","1337","22143","4001") -Profile Any
# === Telnet / ADB ===
New-NetFirewallRule -DisplayName "Block-Telnet-ADB-Out" -Direction Outbound -Action Block -Protocol TCP -RemotePort @("23","2323","5555") -Profile Any
# === Kaiji ===
New-NetFirewallRule -DisplayName "Block-Kaiji-Out" -Direction Outbound -Action Block -Protocol TCP -RemotePort @("24","10081","808","8080","8087","8888") -Profile Any
# === Blockchain C2 ===
New-NetFirewallRule -DisplayName "Block-Blockchain-C2-Out" -Direction Outbound -Action Block -Protocol TCP -RemotePort @("30303","8545","9944","5001") -Profile Any
# === TR-069 / Huawei ===
New-NetFirewallRule -DisplayName "Block-TR069-Out" -Direction Outbound -Action Block -Protocol TCP -RemotePort @("7547","35000","50023","58000") -Profile Any   
netstat -ano
nmap
wsl
# 1. Закрыть SMB (445) от внешних — оставить только LAN
New-NetFirewallRule -DisplayName "Block-SMB-External" -Direction Inbound -Action Block -Protocol TCP -LocalPort 445 -RemoteAddress Any -Profile Public
# 2. Закрыть RPC (135) от внешних
New-NetFirewallRule -DisplayName "Block-RPC-External" -Direction Inbound -Action Block -Protocol TCP -LocalPort 135 -RemoteAddress Any -Profile Public
# 3. Отключить LLMNR (убирает UDP 5355)
Set-DnsClientServerAddress -Name (Get-NetAdapter | Where-Object Status -eq "Up").Name -RegisterThisConnectionsAddress $false
# Или через реестр:
New-ItemProperty -Path "HKLM:\SYSTEM\CurrentControlSet\Services\Dnscache\Parameters" -Name "EnableLLMNR" -Value 0 -PropertyType DWord -Force
# 4. MQTT (8883) — сначала проверить PID 24748
Get-Process -Id 24748 | Select-Object Id, ProcessName, Path
# Если не ваш IoT-сервис → блокировать:
New-NetFirewallRule -DisplayName "Block-MQTT-Out" -Direction Outbound -Action Block -Protocol TCP -RemotePort 8883 -Profile Any   
New-NetFirewallRule -DisplayName "RPC dynamic Range" -Direction Inbound -Action Block -Protocol TCP -LocalPort "49152-65535" -RemoteAddress Any -Profile Public
New-NetFirewallRule -DisplayName "Block-iPhone-Sync-In" -Direction Inbound -Action Block -Protocol TCP -LocalPort "62078-62097" -Profile Any
# ═══════════════════════════════════════════
#  INBOUND
# ═══════════════════════════════════════════
# SMB (445) — only LAN
New-NetFirewallRule -DisplayName "Block-SMB-External" -Direction Inbound -Action Block -Protocol TCP -LocalPort 445 -RemoteAddress Any -Profile Public
# RPC Endpoint Mapper (135)
New-NetFirewallRule -DisplayName "Block-RPC-External" -Direction Inbound -Action Block -Protocol TCP -LocalPort 135 -RemoteAddress Any -Profile Public
# RPC Dynamic (49152-65535)
New-NetFirewallRule -DisplayName "Block-RPC-Dynamic-External" -Direction Inbound -Action Block -Protocol TCP -LocalPort "49152-65535" -RemoteAddress Any -Profile Public
# IRC
New-NetFirewallRule -DisplayName "Block-IRC-In" -Direction Inbound -Action Block -Protocol TCP -LocalPort @("6660-6697","194","700","9999") -Profile Any
# SMTP
New-NetFirewallRule -DisplayName "Block-SMTP-In" -Direction Inbound -Action Block -Protocol TCP -LocalPort 25 -Profile Any
# Telnet / ADB
New-NetFirewallRule -DisplayName "Block-Telnet-ADB-In" -Direction Inbound -Action Block -Protocol TCP -LocalPort @("23","2323","5555") -Profile Any
# Kaiji
New-NetFirewallRule -DisplayName "Block-Kaiji-In" -Direction Inbound -Action Block -Protocol TCP -LocalPort @("24","10081","808","8080","8087","8888") -Profile Any
# P2P / DHT
New-NetFirewallRule -DisplayName "Block-P2P-In" -Direction Inbound -Action Block -Protocol UDP -LocalPort @("6881-6889","1337","22143","4001") -Profile Any
# Blockchain C2
New-NetFirewallRule -DisplayName "Block-Blockchain-C2-In" -Direction Inbound -Action Block -Protocol TCP -LocalPort @("30303","8545","9944","5001") -Profile Any
# TR-069
New-NetFirewallRule -DisplayName "Block-TR069-In" -Direction Inbound -Action Block -Protocol TCP -LocalPort @("7547","35000","50023","58000") -Profile Any
# iPhone sync
New-NetFirewallRule -DisplayName "Block-iPhone-Sync-In" -Direction Inbound -Action Block -Protocol TCP -LocalPort "62078-62097" -Profile Any
# ═══════════════════════════════════════════
#  OUTBOUND
# ═══════════════════════════════════════════
# IRC
New-NetFirewallRule -DisplayName "Block-IRC-Out" -Direction Outbound -Action Block -Protocol TCP -RemotePort @("6660-6697","194","700","9999") -Profile Any
# SMTP
New-NetFirewallRule -DisplayName "Block-SMTP-Out" -Direction Outbound -Action Block -Protocol TCP -RemotePort 25 -Profile Any
# DoT
New-NetFirewallRule -DisplayName "Block-DoT-Out" -Direction Outbound -Action Block -Protocol TCP -RemotePort 853 -Profile Any
# MQTT (если не нужен)
New-NetFirewallRule -DisplayName "Block-MQTT-Out" -Direction Outbound -Action Block -Protocol TCP -RemotePort 8883 -Profile Any
# P2P / DHT
New-NetFirewallRule -DisplayName "Block-P2P-DHT-Out" -Direction Outbound -Action Block -Protocol UDP -RemotePort @("6881-6889","1337","22143","4001") -Profile Any
# Telnet / ADB
New-NetFirewallRule -DisplayName "Block-Telnet-ADB-Out" -Direction Outbound -Action Block -Protocol TCP -RemotePort @("23","2323","5555") -Profile Any
# Kaiji
New-NetFirewallRule -DisplayName "Block-Kaiji-Out" -Direction Outbound -Action Block -Protocol TCP -RemotePort @("24","10081","808","8080","8087","8888") -Profile Any
# Blockchain C2
New-NetFirewallRule -DisplayName "Block-Blockchain-C2-Out" -Direction Outbound -Action Block -Protocol TCP -RemotePort @("30303","8545","9944","5001") -Profile Any
# TR-069
New-NetFirewallRule -DisplayName "Block-TR069-Out" -Direction Outbound -Action Block -Protocol TCP -RemotePort @("7547","35000","50023","58000") -Profile Any   
