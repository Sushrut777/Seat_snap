// Code shared by every page: the popup box, countdown timer, mobile navbar toggle, and form validation.

// ---------- Mobile navbar toggle (replaces Bootstrap collapse JS) ----------
$("#navToggle").on("click", function () {
    const $nav = $("#mainNav").toggleClass("open");
    $(this).attr("aria-expanded", $nav.hasClass("open"));
});

// ---------- Popup ----------

// Shows our own popup and dims the page behind it.
// onOk runs when the user clicks OK. If showCancel is false, only OK is shown.
function showPopup(title, text, onOk, showCancel = true) {
    $("#popupTitle").text(title);
    $("#popupText").text(text);
    $("#popupCancel").toggle(showCancel);
    $("#overlay").addClass("show");

    // .off() first so old click handlers don't pile up
    $("#popupOk").off("click").on("click", function () {
        hidePopup();
        if (onOk) onOk();
    });
}

function hidePopup() {
    $("#overlay").removeClass("show");
}

$("#popupCancel").on("click", hidePopup);

// ---------- Hold countdown ----------
// Counts down from "seconds" inside $el (mm:ss). Calls onEnd when it hits zero.
function startCountdown(seconds, $el, onEnd) {
    let left = seconds;
    function tick() {
        const m = Math.floor(left / 60);
        const s = left % 60;
        $el.text(m + ":" + String(s).padStart(2, "0"));
        if (left <= 0) {
            clearInterval(timer);
            if (onEnd) onEnd();
        }
        left--;
    }
    const timer = setInterval(tick, 1000);
    tick();
    return timer;
}

// ---------- Form validation ----------
// Regular expressions for each type of input.
// PHP checks the same rules again on the server, because JavaScript can be turned off.
const rules = {
    name: {
        regex: /^[A-Za-z][A-Za-z .'-]{1,49}$/,
        message: "Use letters only (2 to 50 characters)."
    },
    email: {
        regex: /^[^\s@]+@[^\s@]+\.[A-Za-z]{2,}$/,
        message: "Enter a valid email like name@example.com."
    },
    phone: {
        regex: /^\d{3}-?\d{3}-?\d{4}$/,
        message: "Enter a 10 digit phone number, e.g. 250-555-0100."
    },
    // At least 8 characters with one capital, one small letter, one number and one symbol
    password: {
        regex: /^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[^A-Za-z\d]).{8,}$/,
        message: "At least 8 characters with upper case, lower case, a number and a symbol."
    },
    card: {
        regex: /^(\d{4} ?){3}\d{4}$/,
        message: "Card number must be 16 digits."
    },
    expiry: {
        regex: /^(0[1-9]|1[0-2])\/\d{2}$/,
        message: "Use MM/YY format."
    },
    cvv: {
        regex: /^\d{3}$/,
        message: "CVV is 3 digits."
    },
    price: {
        regex: /^\d+(\.\d{1,2})?$/,
        message: "Enter a price like 25 or 25.50."
    }
};

// Checks one input and shows the error under it. Returns true if it is fine.
function checkField(input) {
    const $input = $(input);
    const value = $input.val().trim();
    const rule = rules[$input.data("rule")];
    let error = "";

    if ($input.is(":checkbox")) {
        if ($input.prop("required") && !$input.is(":checked")) error = "Please tick this box.";
    } else if ($input.prop("required") && value === "") {
        error = "This field is required.";
    } else if (rule && value !== "" && !rule.regex.test(value)) {
        error = rule.message;
    } else if ($input.data("match") && value !== $($input.data("match")).val()) {
        error = "Passwords do not match.";
    }

    $input.toggleClass("is-invalid", error !== "");
    $input.next(".invalid-feedback").remove();
    if (error) {
        $input.after('<div class="invalid-feedback">' + error + "</div>");
    }
    return error === "";
}

// Check while typing (after leaving the field once) and again on submit
$(document).on("blur", "form.validate :input[required], form.validate [data-rule]", function () {
    checkField(this);
});

$(document).on("submit", "form.validate", function (e) {
    let ok = true;
    $(this).find(":input[required], [data-rule], [data-match]").each(function () {
        if (!checkField(this)) ok = false;
    });
    if (!ok) {
        e.preventDefault();
        e.stopImmediatePropagation(); // don't show the confirm popup if the form is wrong
        $(this).find(".is-invalid").first().focus();
    }
});

// Any form with data-confirm asks first, e.g. cancel booking or delete event.
// This is added after the validation handler so validation always runs first.
$(document).on("submit", "form[data-confirm]", function (e) {
    const form = this;
    if (form.dataset.confirmed) return; // already said yes
    e.preventDefault();
    showPopup("Are you sure?", form.dataset.confirm, function () {
        form.dataset.confirmed = "yes";
        form.submit();
    });
});

// Live password strength hint on register / reset pages
$(document).on("input", "#password", function () {
    const v = $(this).val();
    let score = 0;
    if (v.length >= 8) score++;
    if (/[A-Z]/.test(v) && /[a-z]/.test(v)) score++;
    if (/\d/.test(v)) score++;
    if (/[^A-Za-z\d]/.test(v)) score++;
    const words = ["Too short", "Weak", "Okay", "Good", "Strong"];
    $("#strength").text(v ? "Strength: " + words[score] : "");
});