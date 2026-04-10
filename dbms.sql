
// ================= BUILDING =================

// ye building table hai (har project / tower)
buildings [icon: building, color: blue] {
  building_id int pk
  name string
  location string
}

// ================= FLOOR =================

// ye floors hai (har building ke andar multiple floors)
floors [icon: layers, color: purple] {
  floor_id int pk
  building_id int
  floor_number int
}

// ================= ELEVATOR =================

// ye elevator hai (har building me multiple lifts hoti hain)
elevators [icon: arrow-up-down, color: green] {
  elevator_id int pk
  building_id int
  capacity int
}

// optional: shaft (advanced design feel deta hai 😎)
elevator_shafts [icon: square, color: orange] {
  shaft_id int pk
  building_id int
}

// ek shaft me ek elevator hota hai
elevators.elevator_id - elevator_shafts.shaft_id

// ================= FLOOR SERVICE (M:N) =================

// ye batata hai kaunsa elevator kaunsa floor serve karta hai
elevator_floors [icon: link, color: red] {
  id int pk
  elevator_id int
  floor_id int
}

// ================= REQUEST =================

// jab user button dabata hai tab request banti hai
floor_requests [icon: bell, color: purple] {
  request_id int pk
  floor_id int
  request_time timestamp
  direction string   // up / down
  status string   // pending / assigned / completed
}

// ================= ASSIGNMENT =================

// kaunsa elevator request handle karega
ride_assignments [icon: send, color: blue] {
  assignment_id int pk
  request_id int
  elevator_id int
  assigned_time timestamp
}

// ================= RIDE LOG =================

// actual ride history store karega (analytics ke liye)
ride_logs [icon: activity, color: green] {
  ride_id int pk
  elevator_id int
  start_floor int
  end_floor int
  start_time timestamp
  end_time timestamp
}

// ================= STATUS =================

// elevator ka current status (dynamic data alag rakha hai ✔)
elevator_status [icon: cpu, color: orange] {
  status_id int pk
  elevator_id int
  current_floor int
  state string   // idle / moving / maintenance
  updated_at timestamp
}

// ================= MAINTENANCE =================

// maintenance history (important for real system)
maintenance [icon: tool, color: red] {
  maintenance_id int pk
  elevator_id int
  start_date timestamp
  end_date timestamp
  description string
}

// ================= RELATIONS =================

// ek building me multiple floors hote hain
buildings.building_id < floors.building_id

// ek building me multiple elevators hote hain
buildings.building_id < elevators.building_id

// ek building me multiple shafts hote hain
buildings.building_id < elevator_shafts.building_id

// ek elevator multiple floors serve karega (M:N handled above)
elevators.elevator_id < elevator_floors.elevator_id
floors.floor_id < elevator_floors.floor_id

// ek floor se multiple requests aa sakti hain
floors.floor_id < floor_requests.floor_id

// ek request ek elevator ko assign hoti hai
floor_requests.request_id - ride_assignments.request_id

// ek elevator multiple requests handle karega
elevators.elevator_id < ride_assignments.elevator_id

// ek elevator multiple rides karega
elevators.elevator_id < ride_logs.elevator_id

// ek elevator ka ek current status hota hai
elevators.elevator_id - elevator_status.elevator_id

// maintenance history (multiple records per elevator)
elevators.elevator_id < maintenance.elevator_id
