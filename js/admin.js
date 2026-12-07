// Admin pages: table search, poster drag and drop, seat layout preview.
// Each part checks if its element is on the page first, so one file works for all admin pages.

// ---------- Search a table without reloading ----------
// Hides rows that don't contain the typed text
function tableSearch(inputId, tableId) {
    $(inputId).on("input", function () {
        const text = $(this).val().toLowerCase();
        $(tableId + " tbody tr").each(function () {
            $(this).toggle($(this).text().toLowerCase().includes(text));
        });
    });
}
tableSearch("#bookingSearch", "#bookingTable");
tableSearch("#userSearch", "#userTable");

// ---------- Poster drag and drop ----------
const $drop = $("#dropZone");
const fileInput = document.getElementById("posterInput");

if ($drop.length) {
    // Clicking the box opens the hidden file input
    $drop.on("click", () => fileInput.click());

    // dragover must call preventDefault or the browser just opens the image
    $drop.on("dragover", function (e) {
        e.preventDefault();
        $drop.addClass("dragover");
    });
    $drop.on("dragleave", () => $drop.removeClass("dragover"));

    $drop.on("drop", function (e) {
        e.preventDefault();
        $drop.removeClass("dragover");
        const files = e.originalEvent.dataTransfer.files;
        if (files.length) {
            fileInput.files = files; // put the dropped file into the real input so it gets submitted
            previewPoster(files[0]);
        }
    });

    $(fileInput).on("change", function () {
        if (this.files.length) previewPoster(this.files[0]);
    });
}

// Shows the picked image inside the drop box before uploading
function previewPoster(file) {
    if (!/^image\/(jpeg|png|webp)$/.test(file.type)) {
        showPopup("Wrong file type", "Please choose a JPG, PNG or WEBP image.", null, false);
        fileInput.value = "";
        return;
    }
    if (file.size > 2 * 1024 * 1024) {
        showPopup("File too big", "The poster must be smaller than 2 MB.", null, false);
        fileInput.value = "";
        return;
    }
    const reader = new FileReader();
    reader.onload = function (e) {
        $drop.find("img").remove();
        $drop.append('<img alt="Poster preview">').find("img").attr("src", e.target.result);
    };
    reader.readAsDataURL(file);
}

// ---------- Seat layout preview ----------
function drawLayout() {
    const rows = Math.min(parseInt($("#seat_rows").val()) || 0, 26);
    const perRow = Math.min(parseInt($("#seats_per_row").val()) || 0, 30);
    let html = "";

    for (let r = 0; r < rows; r++) {
        html += '<div class="seat-row"><span class="row-label">' + String.fromCharCode(65 + r) + "</span>";
        for (let n = 1; n <= perRow; n++) {
            // rows A and B are premium, shown darker
            html += '<span class="seat ' + (r < 2 ? "selected" : "") + '" style="width:10px;height:10px;cursor:default"></span>';
        }
        html += "</div>";
    }
    $("#layoutPreview").html(html);
    $("#seatCount").text(rows * perRow + " seats");
}

if ($("#layoutPreview").length) {
    $("#seat_rows, #seats_per_row").on("input", drawLayout);
    drawLayout();
}
