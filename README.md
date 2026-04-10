# 🏢 Smart Elevator Control System - ER Diagram

## 📌 Project Overview
This project represents the database design (ER Diagram) for a smart elevator control system used in large commercial buildings such as offices, malls, airports, hospitals, and high-rise residential complexes.

The system is designed to manage multiple buildings, elevators, floor requests, ride assignments, elevator status, and maintenance tracking.

---

## 🎯 Objective
To design a scalable and structured database model that supports real-time elevator operations:

Building → Floors → Elevator → Request → Assignment → Ride → Status → Maintenance

---

## 🧱 Entities Included
- **Buildings**
- **Floors**
- **Elevators**
- **Elevator_Shafts** (optional structure)
- **Elevator_Floors** (junction table)
- **Floor_Requests**
- **Ride_Assignments**
- **Ride_Logs**
- **Elevator_Status**
- **Maintenance**

---

## 🔗 Relationships
- One building contains multiple floors
- One building contains multiple elevators
- One elevator can serve multiple floors
- One floor can be served by multiple elevators (many-to-many)
- One floor can generate multiple requests
- Each request is assigned to one elevator
- One elevator can handle multiple ride requests
- Each elevator performs multiple rides over time
- Each elevator has a current status
- Maintenance history is tracked separately for each elevator

--
