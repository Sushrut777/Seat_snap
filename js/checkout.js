// Checkout page: hold countdown + auto formatting for the card fields

const $timer = $("#holdTimer");

startCountdown($timer.data("seconds"), $timer, function () {
    // Time is up, block the page with the popup and send them back
    $("form.validate button").prop("disabled", true);
    showPopup("Time's up", "Your seat hold has expired and the seats were released. Please pick them again.", function () {
        window.location = BASE_URL + "events.php";
    }, false);
});

// Add a space after every 4 digits: 4242424242424242 -> 4242 4242 4242 4242
$("#card_number").on("input", function () {
    const digits = $(this).val().replace(/\D/g, "").slice(0, 16);
    $(this).val(digits.replace(/(\d{4})(?=\d)/g, "$1 "));
});

// Add the slash in MM/YY automatically
$("#expiry").on("input", function () {
    const digits = $(this).val().replace(/\D/g, "").slice(0, 4);
    $(this).val(digits.length > 2 ? digits.slice(0, 2) + "/" + digits.slice(2) : digits);
});
