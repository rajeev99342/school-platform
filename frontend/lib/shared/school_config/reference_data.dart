/// Indian states and union territories: ISO 3166-2:IN codes without the
/// `IN-` prefix (current codes, including the 2023 changes CG, OD, TS, UK
/// and the merged DH), in name order. The server checks only the shape
/// (`^[A-Z]{2}$`); a stored code not listed here is still shown.
const Map<String, String> indianStates = <String, String>{
  'AN': 'Andaman and Nicobar Islands',
  'AP': 'Andhra Pradesh',
  'AR': 'Arunachal Pradesh',
  'AS': 'Assam',
  'BR': 'Bihar',
  'CH': 'Chandigarh',
  'CG': 'Chhattisgarh',
  'DH': 'Dadra and Nagar Haveli and Daman and Diu',
  'DL': 'Delhi',
  'GA': 'Goa',
  'GJ': 'Gujarat',
  'HR': 'Haryana',
  'HP': 'Himachal Pradesh',
  'JK': 'Jammu and Kashmir',
  'JH': 'Jharkhand',
  'KA': 'Karnataka',
  'KL': 'Kerala',
  'LA': 'Ladakh',
  'LD': 'Lakshadweep',
  'MP': 'Madhya Pradesh',
  'MH': 'Maharashtra',
  'MN': 'Manipur',
  'ML': 'Meghalaya',
  'MZ': 'Mizoram',
  'NL': 'Nagaland',
  'OD': 'Odisha',
  'PY': 'Puducherry',
  'PB': 'Punjab',
  'RJ': 'Rajasthan',
  'SK': 'Sikkim',
  'TN': 'Tamil Nadu',
  'TS': 'Telangana',
  'TR': 'Tripura',
  'UP': 'Uttar Pradesh',
  'UK': 'Uttarakhand',
  'WB': 'West Bengal',
};

/// Default school time zone (ADR-027).
const String defaultTimezone = 'Asia/Kolkata';

/// Time zones offered in the profile form: exact IANA region ids (no
/// offsets). A stored id not listed here is still shown.
const List<String> commonTimezones = <String>[
  defaultTimezone,
  'Asia/Colombo',
  'Asia/Dhaka',
  'Asia/Dubai',
  'Asia/Kathmandu',
  'Asia/Riyadh',
  'Asia/Singapore',
  'Asia/Thimphu',
  'Europe/London',
  'America/New_York',
];
