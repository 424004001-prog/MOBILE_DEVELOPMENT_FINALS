import '../models/uride_models.dart';

class MockData {
  static const String studentName = 'SEAN LAWRENCE TAPANGAN';
  static const String studentSchool = 'National Teachers College';
  static const String studentId = '2024-123456';

  static const popularPickupAreas = [
    'Dapitan',
    'Espana',
    'Quiapo',
    'Sampaloc',
    'Divisoria',
    'Recto',
  ];

  static const destinations = [
    {'name': 'NTC Main', 'address': '629 J. Nepomuceno Street, Quiapo, Manila'},
    {'name': 'CEU', 'address': '9 Mendiola Street, San Miguel, Manila'},
    {'name': 'LRT Legarda', 'address': 'Legarda Street, Sampaloc, Manila'},
    {'name': 'UE', 'address': '2219 C.M. Recto Avenue, Sampaloc, Manila'},
    {'name': 'FEU', 'address': 'Nicanor Reyes Sr. Street, Sampaloc, Manila'},
    {'name': 'UST', 'address': 'España Boulevard, Sampaloc, Manila'},
  ];

  static const routes = [
    ShuttleRoute(
      id: 'route_1',
      routeBadge: 'Route 1',
      title: 'Divisoria - NTC Main',
      summaryPath: 'Passes through: Divisoria > Recto > Mendiola > NTC Main',
      fare: 15,
      estTravelTime: '35 Mins',
      distance: '1.4 km',
      plateNo: 'NTC - 1234',
      driverName: 'Kuya Jobert',
      stops: [
        RouteStop(
          name: 'KP Tower - Divisoria',
          address: 'Recto Ave, San Nicolas, Manila, 1010 Metro Manila',
          time: '6:15 AM',
        ),
        RouteStop(
          name: 'Recto Ave.',
          address: 'C.M. Recto Avenue, Quiapo, Manila',
          time: '6:25 AM',
        ),
        RouteStop(
          name: 'Mendiola',
          address: 'Mendiola Street, San Miguel, Manila',
          time: '6:35 AM',
        ),
        RouteStop(
          name: 'NTC Main',
          address: '629 J. Nepomuceno Street, Quiapo, Manila',
          time: '6:40 AM',
        ),
      ],
      schedules: [
        ScheduleSlot(id: 's1', departureTime: '6:15 AM', arrivalTime: '6:40 AM', seatsLeft: 10),
        ScheduleSlot(id: 's2', departureTime: '6:30 AM', arrivalTime: '7:15 AM', seatsLeft: 7),
        ScheduleSlot(id: 's3', departureTime: '7:00 AM', arrivalTime: '7:45 AM', seatsLeft: 13),
      ],
    ),
    ShuttleRoute(
      id: 'route_2',
      routeBadge: 'Route 2',
      title: 'Sampaloc - NTC Main',
      summaryPath: 'Passes through: Sampaloc > Espana > Mendiola > NTC Main',
      fare: 15,
      estTravelTime: '30 Mins',
      distance: '2.1 km',
      plateNo: 'NTC - 5678',
      driverName: 'Kuya Mario',
      stops: [
        RouteStop(name: 'Sampaloc', address: 'Sampaloc, Manila', time: '6:15 AM'),
        RouteStop(name: 'Espana', address: 'España Blvd, Manila', time: '6:25 AM'),
        RouteStop(name: 'Mendiola', address: 'Mendiola St, Manila', time: '6:38 AM'),
        RouteStop(name: 'NTC Main', address: '629 J. Nepomuceno St, Manila', time: '6:45 AM'),
      ],
      schedules: [
        ScheduleSlot(id: 's4', departureTime: '6:15 AM', arrivalTime: '6:45 AM', seatsLeft: 8),
        ScheduleSlot(id: 's5', departureTime: '6:45 AM', arrivalTime: '7:15 AM', seatsLeft: 11),
      ],
    ),
  ];

  static final bookings = [
    BookingRecord(
      refNo: '123456789',
      route: routes[0],
      dateLabel: 'Sept. 26, 2026',
      timeLabel: '6:15 AM',
      pickupLocation: 'Divisoria - KP Tower',
      destination: 'NTC Main',
      seatNo: 12,
      fare: 15,
      paymentMethod: 'Cash on Pickup',
      status: BookingStatus.upcoming,
    ),
    BookingRecord(
      refNo: '123456780',
      route: routes[1],
      dateLabel: 'Sept. 22, 2026',
      timeLabel: '6:15 AM',
      pickupLocation: 'Espana - KP Tower',
      destination: 'NTC Main',
      seatNo: 8,
      fare: 15,
      paymentMethod: 'Cash on Pickup',
      status: BookingStatus.completed,
    ),
  ];
}