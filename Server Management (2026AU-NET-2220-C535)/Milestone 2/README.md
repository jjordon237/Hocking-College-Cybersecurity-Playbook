# Server Management — NET2220: Milestone 2

**James T. Jordon**

This folder documents web and file services, storage, network access controls, and health checks on Amazon Linux 2023 and Windows Server 2022 Datacenter instances in AWS EC2. The results summarize captured lab work from December 3 and 7, 2026.

## Project Focus

- Configure nginx and IIS and verify the named team-service pages.
- Test a read-only Windows Published share using reader and operator accounts.
- Compare Published share/NTFS permissions with the operator's local Working permissions.
- Add a new 1 GiB gp3 data volume to each server and verify usable storage.
- Restrict HTTP, SSH, and RDP rules to the approved public IPv4 source using `/32`.
- Demonstrate allowed, blocked, and restored HTTP access while preserving management access.
- Run read-only health checks and compare their output with separate service, storage, and network tests.
- Diagnose a real mount-configuration error and explain AWS/customer security responsibilities.

## Milestone 2 Files

| File | Purpose |
| --- | --- |
| [m2_health.sh](m2_health.sh) | Reports Linux identity, nginx/sshd status, root/data filesystem space, the data-volume mount, and listening TCP ports. |
| [m2_health.ps1](m2_health.ps1) | Reports Windows identity, W3SVC/LanmanServer status, volume health/free space, and listening TCP ports. |

## Script Use

Both scripts were executed on their matching course servers, and the output was compared with the recorded lab checks. Their commands inspect status without installing software or changing services, permissions, firewall rules, or storage configuration.

Run each script on its matching Linux or Windows Server instance, from the directory containing the file.

### Linux

```bash
bash -n m2_health.sh && bash m2_health.sh | tee m2_health_output.txt
```

`bash -n` checks Bash syntax before execution. The script verifies that `/srv/data` is a mount point before reporting its free space; otherwise, an ordinary directory could report space from the root filesystem.

### Windows Server PowerShell

```powershell
& .\m2_health.ps1 | Tee-Object -FilePath .\m2_health_output.txt
```

Use the course-approved PowerShell execution settings. The script queries all volumes returned by `Get-Volume`, including those without drive letters, and reports warnings if a query fails.

`tee` and `Tee-Object` display the reports and save local text copies. Review the reported statuses and warnings: these scripts do not calculate an overall pass/fail result. Listening ports require a separate client test to establish remote reachability.

## Recorded Validation

- **Web services:** Linux nginx and Windows IIS served the named pages locally and to the laptop client.
- **Windows permissions:** Reader and operator accounts could read Published but were denied writes through that share. Published allowed Read at the share layer and Read & Execute at the NTFS layer. Working separately granted the operator Modify access, so its local write test succeeded.
- **Storage:** Each server received a new 1 GiB gp3 data volume in its instance's Availability Zone. Linux used XFS at `/srv/data`, including successful checks after restart. Windows used an NTFS Data volume assigned `D:`. Storage-test files were written and read back.
- **Linux network control:** Removing the runtime HTTP allowance in firewalld caused the laptop request to time out. Reloading the permanent configuration restored HTTP 200 and curl exit code 0.
- **Windows network control:** Removing the security-group HTTP rule blocked the laptop request while the RDP rule remained allowed. Restoring HTTP from the approved `/32` source restored HTTP 200 and curl exit code 0.
- **Health checks:** Linux reported nginx and sshd active. Windows reported W3SVC and LanmanServer running and the recorded NTFS volumes healthy. Storage and listener output agreed with the separate checks.
- **Troubleshooting:** A missing line break joined the data and EFI entries in `/etc/fstab`. Separating the entries corrected the parse error; mount validation and the storage-file read succeeded. A verified rollback was not demonstrated in the captured evidence.

## Evidence and AI Use

The cumulative Word evidence record holds the detailed commands, original captures, results, and explanations for assessment. This public folder omits account numbers, public IP addresses, instance/volume identifiers, and raw connection details. Public Playbook excerpts must be sanitized before publication.

ChatGPT assisted with the health-script drafts, command explanations, and this README. The results summarized here come from recorded server tests; the script reviews and output comparisons are documented in the evidence record.

## Learning Goals

Build practical skills in service administration, persistent storage, layered access controls, evidence-based troubleshooting, and responsible use of AI-assisted scripts. Distinguish AWS security of the cloud from customer security in the cloud.

This milestone supports the Connection Security Playbook artifact, **Secured Web and File Services on Windows Server and Linux**.
