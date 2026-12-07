// Interactive seat map for seats.php
// 1. Loads the seats as JSON with AJAX
// 2. Draws them row by row
// 3. Lets the user pick seats (the limit comes from the admin settings)
// 4. Sends the picked seats to api/hold.php
// 5. Refreshes every 10 seconds so seats taken by other people show up

const MAX_SEATS = MAX_SEATS_SETTING; // set in footer.php from the admin_settings table
const $map = $("#seatMap");
const eventId = $map.data("event-id");
const storageKey = "seatsnap_selected_" + eventId;

let seats = [];

// Remember picked seats in sessionStorage so a page refresh doesn't lose them
let selected = JSON.parse(sessionStorage.getItem(storageKey) || "[]");

function saveSelection() {
    sessionStorage.setItem(storageKey, JSON.stringify(selected));
}

function loadSeats() {
    $.getJSON(BASE_URL + "api/seats.php", { event_id: eventId })
        .done(function (data) {
            seats = data.seats;
            dropTakenSeats();
            drawMap(data.seats_per_row);
            updateSummary();
        })
        .fail(function () {
            $map.html('<p class="text-danger">Could not load seats. Please refresh the page.</p>');
        });
}

// If a seat I picked got taken by someone else, remove it from my list
function dropTakenSeats() {
    const before = selected.length;
    selected = selected.filter(function (id) {
        const seat = seats.find(s => s.seat_id === id);
        return seat && (seat.status === "available" || seat.status === "mine");
    });
    if (selected.length < before) {
        showPopup("Seat taken", "One of the seats you picked was just taken by someone else.", null, false);
        saveSelection();
    }
}

function drawMap(perRow) {
    let html = "";
    let currentRow = "";

    seats.forEach(function (seat) {
        if (seat.row_label !== currentRow) {
            if (currentRow !== "") html += "</div>";
            currentRow = seat.row_label;
            html += '<div class="seat-row"><span class="row-label">' + currentRow + "</span>";
        }

        let cls = "seat " + seat.status;
        if (selected.includes(seat.seat_id)) cls += " selected";
        if (seat.seat_number === perRow / 2 + 1) cls += " aisle";

        const label = seat.row_label + seat.seat_number + " - $" + Number(seat.price).toFixed(2) + " (" + seat.status + ")";
        const disabled = seat.status === "sold" || seat.status === "held" ? "disabled" : "";

        html += '<button type="button" class="' + cls + '" data-id="' + seat.seat_id + '" title="' + label + '" ' + disabled + ">"
              + seat.seat_number + "</button>";
    });
    html += "</div>";

    $map.html(html);
}

// Clicking a seat picks / unpicks it
$map.on("click", ".seat", function () {
    const id = $(this).data("id");

    if (selected.includes(id)) {
        selected = selected.filter(s => s !== id);
    } else {
        if (selected.length >= MAX_SEATS) {
            showPopup("Limit reached", "You can pick up to " + MAX_SEATS + " seats at a time.", null, false);
            return;
        }
        selected.push(id);
    }

    $(this).toggleClass("selected");
    saveSelection();
    updateSummary();
});

// Right side box with picked seats and total price
function updateSummary() {
    const $list = $("#selectedList").empty();
    let total = 0;

    selected.forEach(function (id) {
        const seat = seats.find(s => s.seat_id === id);
        if (!seat) return;
        total += Number(seat.price);
        $list.append('<li class="list-group-item d-flex justify-content-between">'
            + "<span>Seat " + seat.row_label + seat.seat_number + "</span>"
            + "<span>$" + Number(seat.price).toFixed(2) + "</span></li>");
    });

    if (selected.length === 0) {
        $list.append('<li class="list-group-item text-muted">No seats picked yet.</li>');
    }

    $("#totalPrice").text("$" + total.toFixed(2));
    $("#holdBtn").prop("disabled", selected.length === 0);
}

// Send the picked seats to the server to hold them
$("#holdBtn").on("click", function () {
    const $btn = $(this).prop("disabled", true).text("Holding...");

    $.post(BASE_URL + "api/hold.php", {
        csrf: $("#csrf").val(),
        event_id: eventId,
        seat_ids: selected
    }, null, "json")
        .done(function (res) {
            if (res.ok) {
                sessionStorage.removeItem(storageKey);
                window.location = res.redirect;
            } else if (res.login) {
                window.location = BASE_URL + "login.php?next=" + encodeURIComponent(location.pathname + location.search);
            } else {
                showPopup("Could not hold seats", res.message, null, false);
                loadSeats();
            }
        })
        .fail(function () {
            showPopup("Error", "Something went wrong. Please try again.", null, false);
        })
        .always(function () {
            $btn.prop("disabled", selected.length === 0).text("Hold seats & checkout");
        });
});

loadSeats();
setInterval(loadSeats, 10000);
