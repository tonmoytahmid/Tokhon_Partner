// String servicesJson = '''[
//   {
//     "id": 7,
//     "name": "Truck",
//     "description": "",
//     "type": "rental",
//     "imageUrl": "https://res.cloudinary.com/dcglyvwza/image/upload/v1732506930/services/truck_lcqbyx.png",
//     "created_at": "2024-11-25T04:00:08.000Z",
//     "vehicles": [
//       {
//         "id": 7,
//         "serviceId": 7,
//         "vehicleTypeId": 5,
//         "name": "Truck 1ton",
//         "vehicleTypeName": " Truck 1 ton",
//         "description": "Truck with capacity 1 ton",
//         "image": "https://res.cloudinary.com/dcglyvwza/image/upload/v1732506930/services/truck_lcqbyx.png",
//         "extraOptions": {
//           "capacity": "1 ton",
//           "features": [
//             "Air Condition",
//             "comfortable",
//             "Fast"
//           ]
//         },
//         "perKm": 100,
//         "enabled": true,
//         "capacity": 1,
//         "outsideCity": false,
//         "labourAvailable": false,
//         "vehicleType": {
//           "id": 5,
//           "name": " Truck 1 ton",
//           "description": "Truck with capacity 1 ton",
//           "image": "https://res.cloudinary.com/dcglyvwza/image/upload/v1732506930/services/truck_lcqbyx.png",
//           "extraOptions": {
//             "capacity": "1 ton",
//             "features": [
//               "Air Condition",
//               "comfortable",
//               "Fast"
//             ]
//           }
//         }
//       },
//       {
//         "id": 8,
//         "serviceId": 7,
//         "vehicleTypeId": 6,
//         "name": "Truck 2Ton",
//         "vehicleTypeName": " Truck 2 ton",
//         "description": "Truck with capacity 2 ton",
//         "image": "https://res.cloudinary.com/dcglyvwza/image/upload/v1732506930/services/truck_lcqbyx.png",
//         "extraOptions": {
//           "capacity": "2 ton",
//           "features": [
//             "Air Condition",
//             "comfortable",
//             "Fast"
//           ]
//         },
//         "perKm": 100,
//         "enabled": true,
//         "capacity": 2,
//         "outsideCity": true,
//         "labourAvailable": true,
//         "vehicleType": {
//           "id": 6,
//           "name": " Truck 2 ton",
//           "description": "Truck with capacity 2 ton",
//           "image": "https://res.cloudinary.com/dcglyvwza/image/upload/v1732506930/services/truck_lcqbyx.png",
//           "extraOptions": {
//             "capacity": "2 ton",
//             "features": [
//               "Air Condition",
//               "comfortable",
//               "Fast"
//             ]
//           }
//         }
//       },
//       {
//         "id": 9,
//         "serviceId": 7,
//         "vehicleTypeId": 7,
//         "name": "Truck 3 Ton",
//         "vehicleTypeName": " Truck 3 ton",
//         "description": "Truck with capacity 3 ton",
//         "image": "https://res.cloudinary.com/dcglyvwza/image/upload/v1732506930/services/truck_lcqbyx.png",
//         "extraOptions": {
//           "capacity": "3 ton",
//           "features": [
//             "Air Condition",
//             "comfortable",
//             "Fast"
//           ]
//         },
//         "perKm": 100,
//         "enabled": true,
//         "capacity": 3,
//         "outsideCity": true,
//         "labourAvailable": true,
//         "vehicleType": {
//           "id": 7,
//           "name": " Truck 3 ton",
//           "description": "Truck with capacity 3 ton",
//           "image": "https://res.cloudinary.com/dcglyvwza/image/upload/v1732506930/services/truck_lcqbyx.png",
//           "extraOptions": {
//             "capacity": "3 ton",
//             "features": [
//               "Air Condition",
//               "comfortable",
//               "Fast"
//             ]
//           }
//         }
//       }
//     ]
//   },
//   {
//     "id": 8,
//     "name": "Bike",
//     "description": "",
//     "type": "rental",
//     "imageUrl": "https://res.cloudinary.com/dcglyvwza/image/upload/v1732506932/services/motorcycle_atsd1b.png",
//     "created_at": "2024-11-25T04:00:53.000Z",
//     "vehicles": [
//       {
//         "id": 10,
//         "serviceId": 8,
//         "vehicleTypeId": 8,
//         "name": "Bike Upto 10kg",
//         "vehicleTypeName": " Bike Upto 10kg",
//         "description": "Bike with 10kg capacity",
//         "image": "https://res.cloudinary.com/dcglyvwza/image/upload/v1732506932/services/motorcycle_atsd1b.png",
//         "extraOptions": {
//           "capacity": "10kg capacity",
//           "features": [
//             "Air Condition",
//             "comfortable",
//             "Fast"
//           ]
//         },
//         "perKm": 100,
//         "enabled": true,
//         "capacity": 10,
//         "outsideCity": true,
//         "labourAvailable": true,
//         "vehicleType": {
//           "id": 8,
//           "name": " Bike Upto 10kg",
//           "description": "Bike with 10kg capacity",
//           "image": "https://res.cloudinary.com/dcglyvwza/image/upload/v1732506932/services/motorcycle_atsd1b.png",
//           "extraOptions": {
//             "capacity": "10kg capacity",
//             "features": [
//               "Air Condition",
//               "comfortable",
//               "Fast"
//             ]
//           }
//         }
//       },
//       {
//         "id": 11,
//         "serviceId": 8,
//         "vehicleTypeId": 9,
//         "name": "Bike Upto 20kg",
//         "vehicleTypeName": " Bike Upto 20kg",
//         "description": "Bike with 20kg capacity",
//         "image": "https://res.cloudinary.com/dcglyvwza/image/upload/v1732506932/services/motorcycle_atsd1b.png",
//         "extraOptions": {
//           "capacity": "20kg capacity",
//           "features": [
//             "Air Condition",
//             "comfortable",
//             "Fast"
//           ]
//         },
//         "perKm": 100,
//         "enabled": true,
//         "capacity": 20,
//         "outsideCity": true,
//         "labourAvailable": true,
//         "vehicleType": {
//           "id": 9,
//           "name": " Bike Upto 20kg",
//           "description": "Bike with 20kg capacity",
//           "image": "https://res.cloudinary.com/dcglyvwza/image/upload/v1732506932/services/motorcycle_atsd1b.png",
//           "extraOptions": {
//             "capacity": "20kg capacity",
//             "features": [
//               "Air Condition",
//               "comfortable",
//               "Fast"
//             ]
//           }
//         }
//       }
//     ]
//   },
//   {
//     "id": 9,
//     "name": "Cargo van",
//     "description": "",
//     "type": "rental",
//     "imageUrl": "https://res.cloudinary.com/dcglyvwza/image/upload/v1732506937/services/delivery-van_jms1tr.png",
//     "created_at": "2024-11-25T04:01:25.000Z",
//     "vehicles": [
//       {
//         "id": 12,
//         "serviceId": 9,
//         "vehicleTypeId": 10,
//         "name": "Cargo Van 1 ton",
//         "vehicleTypeName": "Cargo Van 1 ton",
//         "description": "Cargo van with 1 ton capacity",
//         "image": "https://res.cloudinary.com/dcglyvwza/image/upload/v1732506937/services/delivery-van_jms1tr.png",
//         "extraOptions": {
//           "capacity": "1ton capacity",
//           "features": [
//             "Air Condition",
//             "comfortable",
//             "Fast"
//           ]
//         },
//         "perKm": 100,
//         "enabled": true,
//         "capacity": 1,
//         "outsideCity": true,
//         "labourAvailable": true,
//         "vehicleType": {
//           "id": 10,
//           "name": "Cargo Van 1 ton",
//           "description": "Cargo van with 1 ton capacity",
//           "image": "https://res.cloudinary.com/dcglyvwza/image/upload/v1732506937/services/delivery-van_jms1tr.png",
//           "extraOptions": {
//             "capacity": "1ton capacity",
//             "features": [
//               "Air Condition",
//               "comfortable",
//               "Fast"
//             ]
//           }
//         }
//       },
//       {
//         "id": 13,
//         "serviceId": 9,
//         "vehicleTypeId": 11,
//         "name": "Cargo Van 2 ton",
//         "vehicleTypeName": "Cargo Van 2 ton",
//         "description": "Cargo van with 2 ton capacity",
//         "image": "https://res.cloudinary.com/dcglyvwza/image/upload/v1732506937/services/delivery-van_jms1tr.png",
//         "extraOptions": {
//           "capacity": "2ton capacity",
//           "features": [
//             "Air Condition",
//             "comfortable",
//             "Fast"
//           ]
//         },
//         "perKm": 100,
//         "enabled": true,
//         "capacity": 2,
//         "outsideCity": true,
//         "labourAvailable": true,
//         "vehicleType": {
//           "id": 11,
//           "name": "Cargo Van 2 ton",
//           "description": "Cargo van with 2 ton capacity",
//           "image": "https://res.cloudinary.com/dcglyvwza/image/upload/v1732506937/services/delivery-van_jms1tr.png",
//           "extraOptions": {
//             "capacity": "2ton capacity",
//             "features": [
//               "Air Condition",
//               "comfortable",
//               "Fast"
//             ]
//           }
//         }
//       },
//       {
//         "id": 14,
//         "serviceId": 9,
//         "vehicleTypeId": 12,
//         "name": "Cargo Van 3 ton",
//         "vehicleTypeName": "Cargo Van 3 ton",
//         "description": "Cargo van with 3 ton capacity",
//         "image": "https://res.cloudinary.com/dcglyvwza/image/upload/v1732506937/services/delivery-van_jms1tr.png",
//         "extraOptions": {
//           "capacity": "3ton capacity",
//           "features": [
//             "Air Condition",
//             "comfortable",
//             "Fast"
//           ]
//         },
//         "perKm": 100,
//         "enabled": true,
//         "capacity": 3,
//         "outsideCity": true,
//         "labourAvailable": true,
//         "vehicleType": {
//           "id": 12,
//           "name": "Cargo Van 3 ton",
//           "description": "Cargo van with 3 ton capacity",
//           "image": "https://res.cloudinary.com/dcglyvwza/image/upload/v1732506937/services/delivery-van_jms1tr.png",
//           "extraOptions": {
//             "capacity": "3ton capacity",
//             "features": [
//               "Air Condition",
//               "comfortable",
//               "Fast"
//             ]
//           }
//         }
//       }
//     ]
//   },
//   {
//     "id": 10,
//     "name": "Recovery",
//     "description": "",
//     "type": "rental",
//     "imageUrl": "https://res.cloudinary.com/dcglyvwza/image/upload/v1732506952/services/transport_1_bzmdcb.png",
//     "created_at": "2024-11-25T04:01:59.000Z",
//     "vehicles": [
//       {
//         "id": 15,
//         "serviceId": 10,
//         "vehicleTypeId": 13,
//         "name": "Recovery Small",
//         "vehicleTypeName": "Recovery Small",
//         "description": "Recovery vehicle with small Capacity",
//         "image": "https://res.cloudinary.com/dcglyvwza/image/upload/v1732506952/services/transport_1_bzmdcb.png",
//         "extraOptions": {
//           "capacity": "small vehicle",
//           "features": [
//             "Air Condition",
//             "comfortable",
//             "Fast"
//           ]
//         },
//         "perKm": 100,
//         "enabled": true,
//         "capacity": 0,
//         "outsideCity": true,
//         "labourAvailable": true,
//         "vehicleType": {
//           "id": 13,
//           "name": "Recovery Small",
//           "description": "Recovery vehicle with small Capacity",
//           "image": "https://res.cloudinary.com/dcglyvwza/image/upload/v1732506952/services/transport_1_bzmdcb.png",
//           "extraOptions": {
//             "capacity": "small vehicle",
//             "features": [
//               "Air Condition",
//               "comfortable",
//               "Fast"
//             ]
//           }
//         }
//       },
//       {
//         "id": 16,
//         "serviceId": 10,
//         "vehicleTypeId": 14,
//         "name": "Recovery Medium",
//         "vehicleTypeName": "Recovery Medium",
//         "description": "Recovery vehicle with medium Capacity",
//         "image": "https://res.cloudinary.com/dcglyvwza/image/upload/v1732506952/services/transport_1_bzmdcb.png",
//         "extraOptions": {
//           "capacity": "medium vehicle",
//           "features": [
//             "Air Condition",
//             "comfortable",
//             "Fast"
//           ]
//         },
//         "perKm": 100,
//         "enabled": true,
//         "capacity": 0,
//         "outsideCity": true,
//         "labourAvailable": true,
//         "vehicleType": {
//           "id": 14,
//           "name": "Recovery Medium",
//           "description": "Recovery vehicle with medium Capacity",
//           "image": "https://res.cloudinary.com/dcglyvwza/image/upload/v1732506952/services/transport_1_bzmdcb.png",
//           "extraOptions": {
//             "capacity": "medium vehicle",
//             "features": [
//               "Air Condition",
//               "comfortable",
//               "Fast"
//             ]
//           }
//         }
//       },
//       {
//         "id": 17,
//         "serviceId": 10,
//         "vehicleTypeId": 15,
//         "name": "Recovery Heavy",
//         "vehicleTypeName": "Recovery Heavy",
//         "description": "Recovery vehicle with heavy Capacity",
//         "image": "https://res.cloudinary.com/dcglyvwza/image/upload/v1732506952/services/transport_1_bzmdcb.png",
//         "extraOptions": {
//           "capacity": "heavy vehicle",
//           "features": [
//             "Air Condition",
//             "comfortable",
//             "Fast"
//           ]
//         },
//         "perKm": 100,
//         "enabled": true,
//         "capacity": 0,
//         "outsideCity": true,
//         "labourAvailable": true,
//         "vehicleType": {
//           "id": 15,
//           "name": "Recovery Heavy",
//           "description": "Recovery vehicle with heavy Capacity",
//           "image": "https://res.cloudinary.com/dcglyvwza/image/upload/v1732506952/services/transport_1_bzmdcb.png",
//           "extraOptions": {
//             "capacity": "heavy vehicle",
//             "features": [
//               "Air Condition",
//               "comfortable",
//               "Fast"
//             ]
//           }
//         }
//       }
//     ]
//   }
// ]''';

String servicesJson = """
[
  {
    "id": 10,
    "name": "Ambulance",
    "description": "",
    "type": "emergency",
    "imageUrl": "https://res.cloudinary.com/dcglyvwza/image/upload/v1733402991/services/ambulance_oueumk.png",
    "created_at": "2024-11-25T04:00:08.000Z",
    "vehicles": [
      {
        "id": 14,
        "serviceId": 10,
        "vehicleTypeId": 12,
        "name": "Basic Ambulance",
        "vehicleTypeName": "Basic Ambulance",
        "description": "Basic ambulance with medical support",
        "image": "https://res.cloudinary.com/dcglyvwza/image/upload/v1733402991/services/ambulance_oueumk.png",
        "extraOptions": {
          "features": [
            "Basic medical support",
            "AC available",
            "Fast response"
          ]
        },
        "perKm": 150,
        "enabled": true,
        "capacity": 2,
        "outsideCity": true,
        "labourAvailable": false,
        "vehicleType": {
          "id": 12,
          "name": "Basic Ambulance",
          "description": "Basic ambulance with medical support",
          "image": "https://res.cloudinary.com/dcglyvwza/image/upload/v1733402991/services/ambulance_oueumk.png",
          "extraOptions": {
            "features": [
              "Basic medical support",
              "AC available",
              "Fast response"
            ]
          }
        }
      }
    ]
  },
  {
    "id": 11,
    "name": "Car",
    "description": "",
    "type": "rental",
    "imageUrl": "https://res.cloudinary.com/dcglyvwza/image/upload/v1733403175/services/car_wdftj0.png",
    "created_at": "2024-11-25T04:01:25.000Z",
    "vehicles": [
      {
        "id": 15,
        "serviceId": 11,
        "vehicleTypeId": 13,
        "name": "Car Sedan",
        "vehicleTypeName": "Car Sedan",
        "description": "Sedan with 4 seats",
        "image": "https://res.cloudinary.com/dcglyvwza/image/upload/v1733403175/services/car_wdftj0.png",
        "extraOptions": {
          "features": [
            "Comfortable",
            "AC available",
            "Economical"
          ]
        },
        "perKm": 50,
        "enabled": true,
        "capacity": 4,
        "outsideCity": true,
        "labourAvailable": false,
        "vehicleType": {
          "id": 13,
          "name": "Car Sedan",
          "description": "Sedan with 4 seats",
          "image": "https://res.cloudinary.com/dcglyvwza/image/upload/v1733403175/services/car_wdftj0.png",
          "extraOptions": {
            "features": [
              "Comfortable",
              "AC available",
              "Economical"
            ]
          }
        }
      }
    ]
  },
  {
    "id": 7,
    "name": "Truck",
    "description": "",
    "type": "rental",
    "imageUrl": "https://res.cloudinary.com/dcglyvwza/image/upload/v1732506930/services/truck_lcqbyx.png",
    "created_at": "2024-11-25T04:00:08.000Z",
    "vehicles": [
      {
        "id": 7,
        "serviceId": 7,
        "vehicleTypeId": 5,
        "name": "Truck 1ton",
        "vehicleTypeName": " Truck 1 ton",
        "description": "Truck with capacity 1 ton",
        "image": "https://res.cloudinary.com/dcglyvwza/image/upload/v1732506930/services/truck_lcqbyx.png",
        "extraOptions": {
          "productTypeRequired": true,
          "capacity": "1 ton",
          "dateTimeRequired": true,
          "features": [
            "Air Condition",
            "Comfortable",
            "Fast"
          ]
        },
        "perKm": 100,
        "enabled": true,
        "capacity": 1,
        "outsideCity": true,
        "labourAvailable": true,
        "vehicleType": {
          "id": 5,
          "name": " Truck 1 ton",
          "description": "Truck with capacity 1 ton",
          "image": "https://res.cloudinary.com/dcglyvwza/image/upload/v1732506930/services/truck_lcqbyx.png",
          "extraOptions": {
            "capacity": "1 ton",
            "features": [
              "Air Condition",
              "Comfortable",
              "Fast"
            ]
          }
        }
      }
    ]
  }
]

""";
