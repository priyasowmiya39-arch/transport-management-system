// GLOBAL VARIABLES
let selectedMode = null;
let routingControl = null;

// MAP
var map = L.map('map').setView([13.0827, 80.2707], 13);

L.tileLayer('https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png').addTo(map);

// USER LOCATION
navigator.geolocation.getCurrentPosition(function(pos) {
    let lat = pos.coords.latitude;
    let lng = pos.coords.longitude;

    map.setView([lat, lng], 15);

    L.marker([lat, lng]).addTo(map)
        .bindPopup("You are here")
        .openPopup();
});

// SELECT MODE
function selectMode(mode) {
    selectedMode = mode;

    document.querySelectorAll(".transport-options button")
        .forEach(btn => btn.style.background = "#eee");

    document.getElementById(mode).style.background = "#3751FE";

    console.log("Selected:", mode);
}

// ROUTE
function showRoute(fromLat, fromLng, toLat, toLng) {
    if (routingControl) {
        map.removeControl(routingControl);
    }

    routingControl = L.Routing.control({
        waypoints: [
            L.latLng(fromLat, fromLng),
            L.latLng(toLat, toLng)
        ]
    }).addTo(map);
}

// GEOCODING
async function getCoordinates(place) {
    let response = await fetch(`https://nominatim.openstreetmap.org/search?format=json&q=${place}`);
    let data = await response.json();

    if (!data.length) {
        alert("Location not found");
        return null;
    }

    return [parseFloat(data[0].lat), parseFloat(data[0].lon)];
}

// BOOKING
async function handleBooking() {

    if (!selectedMode) {
        alert("Select a transport mode");
        return;
    }

    let from = document.querySelectorAll("input")[0].value;
    let to = document.querySelectorAll("input")[1].value;

    let fromCoords = await getCoordinates(from);
    let toCoords = await getCoordinates(to);

    if (!fromCoords || !toCoords) return;

    showRoute(fromCoords[0], fromCoords[1], toCoords[0], toCoords[1]);

    let distance = map.distance(fromCoords, toCoords) / 1000;

    console.log("Distance:", distance);
}