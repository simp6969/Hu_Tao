# Create inbound firewall rules for TCP 445 and UDP 137
New-NetFirewallRule -DisplayName 'Allow Inbound TCP 445' -Direction Inbound -Profile Domain -Action Allow -Protocol TCP -LocalPort 445
New-NetFirewallRule -DisplayName 'Allow Inbound UDP 137' -Direction Inbound -Profile Domain -Action Allow -Protocol UDP -LocalPort 137

# Enable the built-in "Remote Service Management" firewall group for the Domain profile
Set-NetFirewallRule -DisplayName "Remote Service Management (RPC)" -Profile Domain -Enabled True
Set-NetFirewallRule -DisplayName "Remote Service Management (RPC-EPMAP)" -Profile Domain -Enabled True

# Add or modify the LocalAccountTokenFilterPolicy registry key using a native PowerShell cmdlet
Set-ItemProperty -Path "HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\system" -Name "LocalAccountTokenFilterPolicy" -Value 1 -Type DWORD -Force
Set-ItemProperty -Path 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System' -Name 'LocalAccountTokenFilterPolicy' -Value 1 -Type DWORD -Force
Set-ItemProperty -Path 'HKLM:\SYSTEM\CurrentControlSet\Services\LanmanServer\Parameters' -Name 'AutoShareServer' -Value 1 -Type DWORD -Force
Restart-Service -Name 'LanmanServer' -Force
