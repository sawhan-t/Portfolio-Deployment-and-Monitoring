# 🚀 Portfolio Deployment and Monitoring using Docker, Prometheus & Grafana

## 📌 Project Overview

This project demonstrates the deployment of a personal portfolio website using Docker and the implementation of server monitoring using Prometheus and Grafana.

The portfolio website is containerized using Docker and deployed on an Ubuntu EC2 instance. Prometheus is used to collect server performance metrics, while Grafana provides interactive dashboards to visualize infrastructure performance.

The main objective is to understand application deployment, containerization, infrastructure monitoring, and DevOps practices.

## 🛠️ Technologies Used

| Category | Technologies |
|---|---|
| Cloud Platform | AWS EC2 |
| Operating System | Ubuntu Linux |
| Frontend | HTML5, CSS3 |
| Containerization | Docker |
| Monitoring | Prometheus |
| Metrics Exporter | Node Exporter |
| Visualization | Grafana |
| Version Control | Git & GitHub |

## 🏗️ Project Architecture

```text
              Developer
                  |
                  v
                GitHub
                  |
                  v
             Source Code
                  |
                  v
               Docker
                  |
                  v
           Docker Container
                  |
                  v
          Portfolio Website
                  |
                  v
             AWS EC2
                  |
          Server Monitoring
                  |
                  v
             Node Exporter
                  |
                  v
              Prometheus
                  |
             Metrics Data
                  |
                  v
               Grafana
                  |
                  v
           Monitoring Dashboard
```

## 📂 Project Structure

```text
Portfolio-Deployment-and-Monitoring/
│
├── index.html
├── Dockerfile
└── README.md
```

## 🐳 Docker Deployment

### Step 1: Clone the Repository

```bash
git clone https://github.com/sawhan-t/Portfolio-Deployment-and-Monitoring.git
```

### Step 2: Navigate to Project Directory

```bash
cd Portfolio-Deployment-and-Monitoring
```

### Step 3: Build Docker Image

```bash
docker build -t portfolio-website .
```

### Step 4: Verify Docker Image

```bash
docker images
```

### Step 5: Run Docker Container

```bash
docker run -d -p 8080:80 --name portfolio portfolio-website
```

### Step 6: Verify Running Container

```bash
docker ps
```

### Step 7: Access Portfolio Website

```text
http://YOUR_EC2_PUBLIC_IP:8080
```

## 📊 Monitoring with Prometheus

Prometheus is used to collect and store infrastructure metrics from the Ubuntu EC2 server.

Node Exporter collects system-level metrics, including:

- CPU utilization
- Memory utilization
- Disk usage
- Network statistics
- System load

### Prometheus Configuration

Prometheus uses a scrape configuration to collect metrics from Node Exporter.

Example `prometheus.yml` configuration:

```yaml
global:
  scrape_interval: 15s

scrape_configs:
  - job_name: 'node-exporter'
    static_configs:
      - targets: ['YOUR_EC2_PRIVATE_IP:9100']
```

### Prometheus Access

```text
http://YOUR_PROMETHEUS_SERVER_IP:9090
```

Check the Node Exporter target under:

**Status → Targets**

The target should show as UP.

## 📈 Grafana Dashboard

Grafana is used to visualize the metrics collected by Prometheus.

### Grafana Monitoring Features

- CPU Usage Monitoring
- Memory Usage Monitoring
- Disk Utilization
- Network Traffic
- Server Performance
- System Resource Monitoring

### Grafana Setup

1. Open Grafana in your browser.
2. Navigate to Connections → Data Sources.
3. Add Prometheus as a data source.
4. Enter your Prometheus server URL.
5. Click Save & Test.
6. Import a Node Exporter dashboard.
7. Visualize your server metrics.

### Grafana Access

```text
http://YOUR_GRAFANA_SERVER_IP:3000
```

## 📌 Useful Commands

### Docker Commands

```bash
docker ps
docker ps -a
docker images
docker logs portfolio
docker stop portfolio
docker start portfolio
docker restart portfolio
```

### Prometheus Commands

```bash
sudo systemctl status prometheus
sudo systemctl start prometheus
sudo systemctl enable prometheus
```

### Grafana Commands

```bash
sudo systemctl status grafana-server
sudo systemctl start grafana-server
sudo systemctl enable grafana-server
```

### Node Exporter Commands

```bash
sudo systemctl status node_exporter
sudo systemctl start node_exporter
```

## 🎯 Learning Outcomes

Through this project, I gained practical experience in:

- Deploying applications on AWS EC2.
- Containerizing web applications using Docker.
- Managing Docker images and containers.
- Configuring Prometheus for infrastructure monitoring.
- Using Node Exporter to collect Linux server metrics.
- Integrating Prometheus with Grafana.
- Creating Grafana monitoring dashboards.
- Understanding infrastructure performance monitoring.
- Working with Linux server administration.

## 🔮 Future Improvements

- Implement Jenkins CI/CD automation.
- Configure GitHub Webhooks.
- Automate Docker image builds and deployments.
- Configure Prometheus alert rules.
- Integrate Alertmanager for email notifications.
- Implement HTTPS using SSL certificates.

## 👨‍💻 Author

**Sawhan T**

Aspiring DevOps Engineer

GitHub: https://github.com/sawhan-t

Project Repository:
https://github.com/sawhan-t/Portfolio-Deployment-and-Monitoring
