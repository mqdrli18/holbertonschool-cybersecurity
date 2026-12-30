Create a professional and beginner-friendly README.md file for a Bash scripting project called **0-logging.sh**.

The script demonstrates Linux I/O redirection by redirecting all standard output (stdout) and standard error (stderr) to a log file provided as the first command-line argument.

Include the following sections:

1. **Project Overview** – Briefly explain the purpose of the script.
2. **Objectives** – Explain stdout, stderr, file descriptors, and global output redirection.
3. **Script** – Show the complete Bash script.
4. **How It Works** – Explain `exec > "$1" 2>&1`, `echo`, and `>&2`.
5. **Usage** – Provide commands to make the script executable and run it:
   - `chmod +x 0-logging.sh`
   - `./0-logging.sh execution.log`
6. **Expected Output** – Show the contents of `execution.log`:
   ```text
   Starting Task
   Doing Work
   Error: Work Failed
   ```
7. **Key Takeaways** – Summarize the main Linux redirection concepts learned.

Use clear English, simple technical explanations, proper Markdown formatting, and a professional GitHub style. Keep the README concise and suitable for a beginner learning Bash scripting and Linux system administration.
