#Systeminfo - Linux
Ett Bash-skript som samlar grundläggande information om Linux-systemet.
Skriptet visar data om användare, operativsystem, hårdvara och nätverk.

## Detta visas i skriptet

1. **Användare**
	* Vem som kör skriptet
	* Konton med aktiva skal
	* Sudo-rättigheter

2. **Program / System**
	* Information om OS, kernel och arkitektur
	* Installerad version av Sudo
	* Hur länge systemet varit igång

3. **Hårdvara**
	* Använt och tillgänglit RAM-minne
	* Information om systemets CPU-arkitektur och processor
	* Anslutna hårddiskar och partitioner

4. **Nätverk**
	* Nätverksgränssnitt och tilldelade IP-adresser
	* Routingtabell och standard gateway

## Översikt över kommandon
| Kategori | Kommando | Flaggor / Argument | Grep-filter | Utdata |
| :--- | :--- | :--- | :--- | :--- |
| Användare | `echo` | `$USER` | - | Visar aktuell användare |
| Användare | `cat` | `/etc/passwd` | `grep "sh$"` | Konton med skal |
| Användare | `sudo` | `-l` | - | Visar vilka kommandon användaren har tillåtelse att köra mot root |
| Program / System | `uname` | `-a` | - | Info om OS, kärnan och arkitektur |
| Program / System | `sudo` | `-V` | - | Installerad version av Sudo |
| Program / System | `uptime` | - | - | Visar hur länge systemet varit igång |
| Hårdvara | `free` | `-h` | - | Visar använt och tillgängligt RAM-minne |
| Hårdvara | `lscpu` | - | - | Info om systemet CPU-arkitektur och processor |
| Hårdvara | `lsblk` | - | - | Visar anslutna hårddiskar och partitioner |
| Nätverk | `ip addr` | - | - | Nätverksgränssnitt och tilldelade IP-adresser |
| Nätverk | `ip` | `route` | - | Routingtabell och standard gateway |

## Skärmdump på utdata
![Skärmdump](dump.png)

## Utvecklingsmiljö 
För att skriva, granska och felsöka i skriptet har en arbetsmiljö på Vim satts upp med följande delar:

**Konfiguration i Vim:**
Kontroll att Vim har stöd för syntaxmarkering (`+syntax`), konfiguration av editorn med syntaxmarkering, färgschema, radnummer, automatisk indentering, tabbsteg och bakgrund

**ShellCheck & ALE:**
Installerat ShellCheck samt ALE för att få varningar och felmarkeringar

**Semgrep:**
Installerat Semgrep med `pipx` för att kunna skanna kod efter risker i mönster och säkerhetsbrister

**Gitleaks:**
Installerat Gitleaks för att kunna hitta nycklar och dylikt i arbetskatalogen  
