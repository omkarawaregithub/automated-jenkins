# 🚀 Automated Linux System Maintenance Using Jenkins Pipeline

<p align="center">
  <img src="https://img.shields.io/badge/Jenkins-CI%2FCD-red?logo=jenkins&logoColor=white" />
  <img src="https://img.shields.io/badge/Linux-System%20Administration-yellow?logo=linux&logoColor=black" />
  <img src="https://img.shields.io/badge/Bash-Scripting-green?logo=gnubash&logoColor=white" />
  <img src="https://img.shields.io/badge/Git-Version%20Control-orange?logo=git&logoColor=white" />
  <img src="https://img.shields.io/badge/GitHub-Repository-black?logo=github&logoColor=white" />
</p>

<p align="center">
  <b>Automating routine Linux system maintenance tasks using Jenkins Declarative Pipeline and Bash scripting.</b>
</p>

---

## 📌 Project Overview

This project demonstrates the automation of routine Linux system maintenance tasks using Jenkins Declarative Pipeline and Bash scripting.

The Jenkins pipeline automatically checks out the source code from GitHub, executes a Linux maintenance script, monitors disk and memory utilization, and removes old log files from the system.

The pipeline is configured with a scheduled trigger to execute maintenance tasks daily at midnight. It also generates maintenance logs, archives build artifacts, and handles pipeline success and failure conditions.

## 🎯 Project Objectives

- Automate routine Linux system maintenance.
- Schedule maintenance tasks using Jenkins.
- Monitor disk space and memory utilization.
- Remove outdated log files.
- Integrate GitHub with Jenkins.
- Generate and archive maintenance execution logs.
- Understand CI/CD pipeline automation.

## 🛠️ Technologies Used

| Technology | Purpose |
|---|---|
| Jenkins | CI/CD pipeline automation |
| Linux | Operating system |
| Bash | Maintenance scripting |
| Git | Version control |
| GitHub | Source code repository |
| Shell Commands | System monitoring and cleanup |

## 🔄 Pipeline Workflow

```text
             GitHub Repository
                     |
                     v
              Jenkins Pipeline
                     |
                     v
             Scheduled Trigger
               (Daily Midnight)
                     |
                     v
             Checkout Source Code
                     |
                     v
             System Maintenance
                     |
                     v
              Execute Bash Script
                     |
          +----------+----------+
          |                     |
          v                     v
      Disk Usage           Memory Usage
      Monitoring           Monitoring
          |                     |
          +----------+----------+
                     |
                     v
             Old Log File Cleanup
               (Older than 7 Days)
                     |
                     v
             Generate Maintenance Log
                     |
                     v
              Archive Artifacts
                     |
                     v
            Pipeline Status Handling
                     |
              Success / Failure
```

## ⚙️ Pipeline Stages

### 1. GitHub Source Code Checkout
- Connects Jenkins to the GitHub repository.
- Checks out the latest source code using `checkout scm`.

### 2. Scheduled Pipeline Execution
- Uses Jenkins cron scheduling.
- Executes the maintenance pipeline daily at midnight.

### 3. System Maintenance
- Identifies the user executing the maintenance task.
- Makes the maintenance script executable.
- Executes the Bash script.
- Captures execution output in a maintenance log.

### 4. Disk Usage Monitoring

Uses:

```bash
df -h
```

Displays filesystem disk usage in a human-readable format.

### 5. Memory Usage Monitoring

Uses:

```bash
free -h
```

Displays system memory and swap utilization.

### 6. Old Log File Cleanup

Uses:

```bash
sudo find /var/log -type f -name "*.log" -mtime +7 -exec rm -f {} \;
```

Identifies and removes `.log` files older than seven days from `/var/log`.

### 7. Logging and Artifact Archiving
- Captures maintenance execution output.
- Generates `maintenance.log`.
- Archives the maintenance log as a Jenkins build artifact.

### 8. Pipeline Status Handling
- Displays a success message when maintenance completes.
- Handles failure conditions.
- Performs temporary log cleanup during failure handling.
- Executes the final archiving step.

## 📂 Project Structure

```text
automated-jenkins/
│
├── Jenkinsfile
│   └── Jenkins Declarative Pipeline
│
├── maintenance.sh
│   └── Linux System Maintenance Script
│
└── README.md
    └── Project Documentation
```

## 💻 Implementation

### Step 1: Clone the Repository

```bash
git clone https://github.com/omkarawaregithub/automated-jenkins.git

cd automated-jenkins
```

### Step 2: Make the Script Executable

```bash
chmod +x maintenance.sh
```

### Step 3: Execute the Script Manually

```bash
./maintenance.sh
```

### Step 4: Configure Jenkins

1. Open the Jenkins dashboard.
2. Click **New Item**.
3. Enter a project name.
4. Select **Pipeline**.
5. Open the Pipeline configuration.
6. Select **Pipeline script from SCM**.
7. Choose Git as the SCM.
8. Add your GitHub repository URL.
9. Select the `main` branch.
10. Set the script path to `Jenkinsfile`.
11. Save the configuration.

### Step 5: Run the Pipeline

Click **Build Now** to execute the pipeline manually.

The configured cron trigger will also schedule the pipeline daily at midnight.

## ⏰ Jenkins Scheduling

Configured cron expression:

```groovy
triggers {
    cron('0 0 * * *')
}
```

| Field | Value | Meaning |
|---|---|---|
| Minute | 0 | At minute zero |
| Hour | 0 | At midnight |
| Day | * | Every day |
| Month | * | Every month |
| Weekday | * | Every weekday |

**Execution frequency:** Daily at 12:00 AM (Jenkins server time).

## 📊 Expected Output

The maintenance script displays:

- System maintenance start message.
- Current execution date.
- Disk usage information.
- Memory usage information.
- Old log file cleanup status.
- Maintenance completion message.

Jenkins archives the execution output as a build artifact named `maintenance.log`.

## 🔐 Important Configuration

The maintenance script uses `sudo` to remove old log files from `/var/log`.

Before running the pipeline, ensure:

- The Jenkins agent runs on a Linux system.
- The Jenkins execution user has the necessary permissions.
- The required `sudo` permissions are configured securely.
- The script is executable.

**Security note:** Do not grant unrestricted passwordless sudo access to Jenkins. Configure only the minimum required permissions.

## 📚 Key Learning Outcomes

Through this project, I explored:

- Jenkins Declarative Pipeline.
- GitHub source code integration.
- Linux system administration.
- Bash scripting.
- Automated task scheduling.
- Disk and memory monitoring.
- Log file management.
- Jenkins build artifact archiving.
- Pipeline success and failure handling.

## 🔮 Future Enhancements

- Add disk usage threshold alerts.
- Integrate email notifications.
- Generate system health reports.
- Add CPU utilization monitoring.
- Integrate monitoring tools such as Prometheus and Grafana.
- Add automated failure notifications.

## 👨‍💻 Author

**Omkar Aware**

M.Sc. Computer Science | Junior DevOps Engineer

GitHub: [@omkarawaregithub](https://github.com/omkarawaregithub)

Project Repository: [Automated Jenkins](https://github.com/omkarawaregithub/automated-jenkins)

---

<p align="center">
  ⭐ If you find this project useful, consider giving it a star!
</p>

<p align="center">
  <b>Built with Jenkins, Linux and Bash Automation.</b>
</p>
