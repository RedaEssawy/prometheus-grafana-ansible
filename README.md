# Multi-Node Infrastructure Monitoring Lab

A practical DevOps monitoring project built to monitor an Ubuntu host machine and multiple Red Hat virtual machines running on KVM using Prometheus, Grafana, Node Exporter, Ansible, and Bash scripting.

This project focuses on infrastructure monitoring, Linux automation, and centralized observability across multiple Linux systems.

---

# Architecture Overview

The monitoring stack collects metrics from both the host machine and KVM guest virtual machines using Prometheus Node Exporter.

* **Ubuntu Host (**``**)**

  * Runs Prometheus and Grafana using Docker Compose
  * Runs a local Node Exporter instance

* **KVM Virtual Machines (**``**)**

  * RHEL 9 VM
  * RHEL 10 VM
  * Both expose Node Exporter metrics on port `9100`

```text
                   +---------------------------------------------------+
                   |                Ubuntu Host Machine                |
                   |                 192.168.1.39                      |
                   |                                                   |
                   |   +-------------------+                           |
                   |   | Prometheus        |                           |
                   |   | Grafana           |                           |
                   |   | Docker Compose    |                           |
                   |   +---------+---------+                           |
                   |             |                                     |
                   |   +---------v---------+                           |
                   |   | Node Exporter     |                           |
                   |   | Port: 9101        |                           |
                   |   +-------------------+                           |
                   +-------------------+-------------------------------+
                                       |
                                       |
                      Scrapes Metrics  |
                                       |
         +-----------------------------v-----------------------------+
         |               KVM Virtual Network (virbr0)               |
         |                  192.168.122.0/24                        |
         |                                                         |
         |   +-------------------+    +-------------------+         |
         |   | RHEL 9 VM         |    | RHEL 10 VM        |         |
         |   | 192.168.122.61    |    | 192.168.122.234   |         |
         |   | Node Exporter     |    | Node Exporter     |         |
         |   | Port: 9100        |    | Port: 9100        |         |
         |   +-------------------+    +-------------------+         |
         +---------------------------------------------------------+
```

---

# Technologies Used

* Prometheus
* Grafana
* Prometheus Node Exporter
* Ansible
* Bash Scripting
* Docker & Docker Compose
* KVM / QEMU
* Ubuntu Linux
* Red Hat Enterprise Linux (RHEL)

---

# Skills Demonstrated

* Infrastructure Monitoring
* Linux System Administration
* Configuration Management with Ansible
* Bash Automation
* Service Management with systemd
* Firewall Configuration with firewalld
* Docker Compose Deployment
* Multi-node Monitoring Architecture

---

# Project Structure

```text
.
├── ansible
│   ├── adduser.sh
│   ├── down-uncomp-move-packages.sh
│   ├── hosts.ini
│   ├── playbook1
│   ├── restart-services.sh
│   ├── service-ubuntu
│   └── service-vms
├── docker-compose.yml
├── prometheus.yml
├── README.md
└── screenshots
    ├── grafana-redhat1.png
    ├── grafana-redhat2.png
    ├── grafana-ubuntu.png
    └── targets-machines.png
```

---

# Automation Workflow

The Ansible playbook automates Node Exporter deployment across all monitored Linux nodes.

The automation process includes:

* Downloading and extracting Node Exporter
* Creating a dedicated `node_exporter` system user
* Deploying systemd service files
* Enabling and starting services
* Configuring firewall rules for port `9100`
* Reloading systemd services automatically

This setup reduces manual configuration and provides consistent deployment across multiple systems.

---

# Deployment Instructions

## Prerequisites

Ensure the following tools are installed:

* Ansible
* Docker
* Docker Compose
* SSH access to target machines

---

## Step 1 — Deploy Node Exporter

Run the Ansible playbook:

```bash
cd ansible/

ansible-playbook -i hosts.ini playbook1
```

---

## Step 2 — Start Prometheus & Grafana

From the project root directory:

```bash
docker-compose up -d
```

---

# Access Services

| Service    | URL                                            |
| ---------- | ---------------------------------------------- |
| Prometheus | [http://localhost:9091](http://localhost:9091) |
| Grafana    | [http://localhost:3000](http://localhost:3000) |

---

# Screenshots

## Grafana Dashboard
![Grafana Red Hat 9](screenshots/grafana-redhat1.png)

![Grafana Red Hat 10](screenshots/grafana-redhat2.png)

![Grafana Ubuntu](screenshots/grafana-ubuntu.png)
---

## Prometheus Targets
![Prometheus Targets](screenshots/targets-machines.png)
---

# Monitored Metrics

The monitoring stack collects and visualizes:

* CPU Usage
* Memory Usage
* Disk Usage
* Network Traffic
* System Load
* Filesystem Statistics
* Node Availability

---

# Adding a New Linux Node

1. Add the target server to `ansible/hosts.ini`

2. Run the Ansible playbook again:

```bash
ansible-playbook -i hosts.ini playbook1
```

3. Add the new target inside `prometheus.yml`

Example:

```yaml
scrape_configs:
  - job_name: 'linux-nodes'
    static_configs:
      - targets:
          - '192.168.122.61:9100'
          - '192.168.122.234:9100'
          - 'NEW_SERVER_IP:9100'
```

4. Restart Prometheus:

```bash
docker-compose restart prometheus
```

---

# Future Improvements

* Add Alertmanager integration
* Add Docker container monitoring
* Add HTTPS reverse proxy
* Add CI/CD pipeline for automated deployment
* Convert Bash scripts into reusable Ansible roles

---

# Learning Outcome

This project helped strengthen practical skills in:

* Linux administration
* Monitoring and observability
* Infrastructure automation
* Multi-node infrastructure management
* Docker-based deployments
* Prometheus and Grafana integration


# Author: Reda Essawy