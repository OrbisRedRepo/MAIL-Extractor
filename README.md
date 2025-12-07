
The Mail Extractor is a Bash script designed to extract email addresses from any text file. It can also optionally filter the results according to a specific email domain (e.g., gmail.com, company.org).

This tool is useful for:

Data cleaning

Email list extraction

Log file analysis

OSINT tasks

Processing large text datasets

The script supports duplicate removal, domain filtering, and includes a built-in help menu.

🚀 Features

Extracts all valid email addresses from any input text file

Optional domain filter using -d domain.com

Removes duplicate email entries

Provides warnings and input validation

Includes built-in help documentation

Generates clean output lists

Works on all Linux/Mac systems with Bash + grep installed

📂 Script Filename

mail_extractor.sh

🛠️ Installation

Give the script execute permission:

chmod +x mail_extractor.sh


You can run it directly afterward.

📜 Usage
Basic Usage
./mail_extractor.sh <input_file> <output_file>

Usage with Domain Filtering
./mail_extractor.sh <input_file> <output_file> -d domain.com

Show Help Menu
./mail_extractor.sh -h

🧪 Examples
Extract all email addresses
./mail_extractor.sh records.txt emails.txt

Extract only Gmail addresses
./mail_extractor.sh records.txt gmail_only.txt -d gmail.com

Extract only company.org addresses
./mail_extractor.sh records.txt company_list.txt -d company.org
