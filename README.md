Log Backup and Reporting ScriptDescription

This script automates the process of backing up system or application logs and generating a tracking report. When executed, it checks for the required directories, creates them if they are missing, safely clones the active logs into a dedicated backup folder, and appends a timestamped confirmation entry to a central report file. It is designed to run locally or as a scheduled background task to prevent data loss.

Linux Command Definitions & Rationale

Below is an alphabetical breakdown of every Linux command utilized in this script, what it means, and why it was selected for this specific task.

1. #! (Shebang)
Definition: 
A special character sequence (# and !) at the absolute beginning of a script that tells the Unix-like operating system which interpreter to use to parse the file.Why it was used: #!/bin/bash ensures that the system executes this file using the Bash shell environment, regardless of which shell the active user is currently running in their terminal.

2. cp (Copy)
Definition: A command used to copy files or directories from a source path to a destination path.

Why it was used: It replicates the files from your live Logs folder into your Logs_backup folder without modifying or deleting the original files.
    -a (Archive flag): Used to preserve original file attributes (like creation dates, ownership, and read/write permissions) and to copy directories recursively.
    -v (Verbose flag): Used to force the terminal to print out exactly which files are being copied in real time, making the script easy to audit and debug.

3. echo
Definition: A core command used to print or output a line of text or string to the terminal screen or to a file.

Why it was used: It generates the status text ("test for file") that serves as our log entry. Combined with the >> redirection operator, it writes this message straight into the report.txt file instead of just showing it on the screen.

4. mkdir (Make Directory)
Definition: A command used to create one or multiple new folders or directories.

Why it was used: It ensures the script never crashes due to a missing folder.-p (Parents flag): Used because it creates any missing parent directories instantly and, crucially, prevents the script from throwing an error if the folder already exists.

5. mv (Move)
Definition: A command used to move files or directories from one location to another, or to rename them.

Why it was used: It transfers the newly created report files (rep*.txt) out of the active working directory and files them safely into the backup folder. Unlike cp, this cleans up the source directory by removing the files after moving them.
    -v (Verbose flag): Used to print the names of the files in the terminal as they are being moved, ensuring you can track exactly what was archived.
    * (Wildcard character): Used to match any string of characters, allowing the command to capture report.txt or any other file beginning with "rep" and ending in ".txt" all at once.



