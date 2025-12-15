List<String> getRegions() {
  return [
    "All",
    "Africa",
    "Asia",
    "Europe",
    "North America",
    "South America",
    "Oceania",
    "Antarctica"
  ];
}

bool isCityInRegion(String cityName, String region) {
  final Map<String, List<String>> regionMap = {
    "Europe": ["London", "Paris", "Berlin", "Madrid", "Rome", "Kyiv", "Warsaw", "Moscow"],
    "Asia": ["Tokyo", "Delhi", "Shanghai", "Mumbai", "Beijing", "Seoul", "Bangkok"],
    "North America": ["New York", "Los Angeles", "Toronto", "Mexico City", "Chicago", "Vancouver"],
    "Africa": ["Cairo", "Lagos", "Johannesburg", "Nairobi", "Casablanca"],
    "South America": ["São Paulo", "Buenos Aires", "Rio", "Lima", "Bogotá"],
    "Oceania": ["Sydney", "Melbourne", "Auckland", "Perth"],
  };

  if (region == "All") return true;
  return regionMap[region]?.contains(cityName) ?? false;
}