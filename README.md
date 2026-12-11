# Rideau Canal Real-Time Monitoring System

## Student Information
- **Name:** Nada Boutou
- **Student ID:** 041174001
- **Course:** CST8916 - Fall 2026

## Project Overview

The Rideau Canal Real-Time Monitoring System is an IoT-based monitoring prototype that simulates environmental sensors at three locations along the Rideau Canal Skateway:

- Dow's Lake
- Fifth Avenue
- National Arts Centre (NAC)

The system collects simulated sensor readings, processes them using Azure Stream Analytics, stores aggregated data in Azure Cosmos DB, archives historical data in Azure Blob Storage, and displays the results through a web dashboard hosted on Azure App Service.

The project demonstrates a cloud-native, real-time data processing pipeline using Microsoft Azure.

> **Note:** This is an educational prototype using simulated sensor readings. It is not an official ice-safety monitoring system.

## Architecture

```mermaid
flowchart TD
    A[Python Sensor Simulator]
    B[Azure IoT Hub]
    C[Azure Stream Analytics]
    D[Azure Cosmos DB]
    E[Azure Blob Storage]
    F[Node.js and Express API]
    G[HTML, CSS, JavaScript and Chart.js]
    H[Azure App Service]

    A --> B
    B --> C
    C --> D
    C --> E
    D --> F
    F --> G
    G --> H
```

## Technology Stack

| Component | Technology |
|---|---|
| Sensor simulation | Python |
| IoT communication | Azure IoT Hub |
| Stream processing | Azure Stream Analytics |
| NoSQL database | Azure Cosmos DB |
| Historical storage | Azure Blob Storage |
| Backend | Node.js and Express |
| Frontend | HTML, CSS and JavaScript |
| Data visualization | Chart.js |
| Web hosting | Azure App Service |
| Version control | Git and GitHub |

## Sensor Data

Three simulated sensors send JSON telemetry every 10 seconds.

Each reading contains:

- `location`
- `timestamp`
- `iceThicknessCm`
- `surfaceTemperatureC`
- `snowAccumulationCm`
- `externalTemperatureC`

## Data Processing

Azure Stream Analytics processes incoming sensor readings using five-minute tumbling windows.

The system calculates:

- Average, minimum and maximum ice thickness.
- Average, minimum and maximum surface temperature.
- Maximum snow accumulation.
- Average external temperature.
- Number of readings received.

### Ice Safety Classification

The prototype uses the following classification rules:

| Status | Conditions |
|---|---|
| Safe | Ice thickness ≥ 30 cm AND surface temperature ≤ -2°C |
| Caution | Ice thickness ≥ 25 cm AND surface temperature ≤ 0°C |
| Unsafe | All other conditions |

These thresholds are for demonstration purposes only and must not be used to determine actual skating safety.

## Data Storage

### Azure Cosmos DB

- Database: `RideauCanalDB`
- Container: `SensorAggregations`
- Partition key: `/location`
- Document ID: `{location}-{timestamp}`

Stores the aggregated sensor data used by the dashboard.

### Azure Blob Storage

- Container: `historical-data`
- Path pattern: `aggregations/{date}/{time}`

Stores historical aggregation data in JSON format.

## Web Dashboard

The dashboard is built with Node.js, Express, HTML, CSS, JavaScript and Chart.js.

It provides:

- Monitoring cards for all three locations.
- Average ice thickness.
- Surface temperature.
- Snow accumulation.
- External temperature.
- Sensor reading counts.
- Safety classification.
- Ice thickness and temperature charts.
- Automatic data refresh every 30 seconds.

## Repository Structure

This project is organized into three repositories:

1. **rideau-canal-monitoring** — Main documentation, architecture and screenshots.
2. **rideau-canal-sensor-simulation** — Python sensor simulator.
3. **rideau-canal-dashboard** — Node.js backend and web dashboard.

See [LINKS.md](LINKS.md) for repository links.

## Local Setup

### 1. Sensor Simulator

Navigate to the sensor simulation repository.

Install dependencies:

```bash
pip install -r requirements.txt
```

Create a `.env` file containing the three IoT Hub device connection strings:

```env
DOWS_LAKE_CONNECTION_STRING=your_connection_string
FIFTH_AVENUE_CONNECTION_STRING=your_connection_string
NAC_CONNECTION_STRING=your_connection_string
```

Run:

```bash
python sensor_simulator.py
```

### 2. Dashboard

Navigate to the dashboard repository.

Install dependencies:

```bash
npm install
```

Create a `.env` file:

```env
COSMOS_ENDPOINT=your_cosmos_endpoint
COSMOS_KEY=your_cosmos_key
COSMOS_DATABASE=RideauCanalDB
COSMOS_CONTAINER=SensorAggregations
PORT=3000
```

Start the application:

```bash
npm start
```

Open `http://localhost:3000`.

## Azure Deployment

The cloud infrastructure includes:

- Azure IoT Hub for receiving telemetry.
- Azure Stream Analytics for five-minute aggregations.
- Azure Cosmos DB for aggregated data.
- Azure Blob Storage for historical data.
- Azure App Service for hosting the dashboard.

The dashboard connects to Cosmos DB using application settings configured in Azure App Service.

## Screenshots

### 1. Azure IoT Hub

**Registered sensor devices**

![IoT Hub Devices](screenshots/01-iot-hub-devices.png)

**Incoming telemetry metrics**

![IoT Hub Metrics](screenshots/02-iot-hub-metrics.png)

### 2. Azure Stream Analytics

**Stream Analytics aggregation query**

![Stream Analytics Query](screenshots/03-stream-analytics-query.png)

**Running Stream Analytics job**

![Stream Analytics Running](screenshots/04-stream-analytics-running.png)

### 3. Data Storage

**Aggregated data in Azure Cosmos DB**

![Cosmos DB Data](screenshots/05-cosmos-db-data.png)

**Historical JSON files in Azure Blob Storage**

![Blob Storage Files](screenshots/06-blob-storage-files.png)
![Blob Storage Files 2](screenshots/06-blob-storage-files2.png)

### 4. Web Dashboard

**Dashboard running locally**

![Local Dashboard](screenshots/09-dashboard-local.png)
![Local Dashboard 2](screenshots/10-dashboard-local.png)

**Dashboard deployed on Azure App Service**

![Azure Dashboard](screenshots/07-dashboard-azure.png)
![Azure Dashboard 2](screenshots/08-dashboard-azure.png)

### 5. GitHub Repositories

**Project repositories**

![GitHub Repositories](screenshots/11-github-repositories.png)


## AI Tools Disclosure

ChatGPT was used throughout the project for technical guidance, troubleshooting, code generation assistance, Azure configuration support, and documentation. All generated suggestions and code were reviewed, adapted, tested, and validated by me.

## Project Purpose

This project demonstrates practical experience with:

- IoT device simulation and telemetry.
- Real-time cloud data ingestion.
- Stream processing and windowed aggregations.
- NoSQL database integration.
- Historical cloud storage.
- Full-stack web development.
- Cloud application deployment.
