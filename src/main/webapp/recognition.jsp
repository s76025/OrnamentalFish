<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Identify Fish | OrnamentalFish</title>

    <link rel="stylesheet" href="css/style.css">
</head>

<body>

    <header class="navbar">

        <div class="logo">
            Ornamental<span>Fish</span>
        </div>

        <nav>
            <a href="index.jsp">Home</a>
            <a href="recognition.jsp" class="active">Identify Fish</a>
            <a href="explore.jsp">Explore Species</a>
            <a href="assessment.jsp">Aquarium Suitability</a>
            <a href="manager.jsp" class="manager-link">Manager</a>
        </nav>

    </header>

    <main class="recognition-container">

        <div class="page-heading">
            <h1>Identify your fish</h1>
            <p>
                Upload a clear photograph of an ornamental fish.
            </p>
        </div>

        <div class="recognition-grid">

            <!-- Image Upload -->

            <section class="upload-section">

                <div class="upload-box">

                    <img id="imagePreview"
                         alt="Uploaded fish image"
                         hidden>

                    <div id="uploadPlaceholder">

                        <h3>Upload fish image</h3>

                        <p>JPG, JPEG or PNG. Maximum 5 MB.</p>

                    </div>

                    <input type="file"
                           id="fishImage"
                           accept=".jpg,.jpeg,.png"
                           hidden>

                    <label for="fishImage" class="browse-btn">
                        Browse Files
                    </label>

                    <p id="fileName"></p>

                </div>

                <p id="errorMessage" class="error-message"></p>

                <button type="button"
                        id="identifyBtn"
                        class="identify-btn"
                        disabled>
                    Preview Result (Demo)
                </button>

                <p id="recognitionStatus"
                   class="recognition-status"
                   role="status">
                </p>

            </section>

            <!-- Photo Guidelines -->

            <aside class="photo-guide">

                <img src="images/betta.jpg"
                     alt="Example photograph of a Betta fish">

                <h3>Photo Guidelines</h3>

                <ul>
                    <li>Use a clear and well-lit image.</li>
                    <li>Include only one fish in the image.</li>
                    <li>Ensure the fish is fully visible.</li>
                    <li>Avoid blurry or heavily edited images.</li>
                </ul>

            </aside>

        </div>

    </main>

    <footer>
        <p>&copy; 2026 OrnamentalFish</p>
        <p>Universiti Malaysia Terengganu | Final Year Project</p>
    </footer>

    <script>

        const fishImage = document.getElementById("fishImage");
        const imagePreview = document.getElementById("imagePreview");
        const placeholder = document.getElementById("uploadPlaceholder");
        const fileName = document.getElementById("fileName");
        const errorMessage = document.getElementById("errorMessage");
        const identifyBtn = document.getElementById("identifyBtn");
        const status = document.getElementById("recognitionStatus");

        let previewUrl = null;

        fishImage.addEventListener("change", function () {

            const file = this.files[0];

            errorMessage.textContent = "";
            fileName.textContent = "";
            status.textContent = "";
            identifyBtn.disabled = true;
            imagePreview.hidden = true;
            placeholder.hidden = false;

            if (previewUrl) {
                URL.revokeObjectURL(previewUrl);
                previewUrl = null;
            }

            if (!file) {
                return;
            }

            const allowedTypes = [
                "image/jpeg",
                "image/png"
            ];

            if (!allowedTypes.includes(file.type)) {

                errorMessage.textContent =
                    "Please upload a JPG, JPEG or PNG image.";

                this.value = "";
                return;
            }

            if (file.size > 5 * 1024 * 1024) {

                errorMessage.textContent =
                    "Image size must not exceed 5 MB.";

                this.value = "";
                return;
            }

            previewUrl = URL.createObjectURL(file);

            imagePreview.src = previewUrl;
            imagePreview.hidden = false;
            placeholder.hidden = true;

            fileName.textContent = file.name;

            identifyBtn.disabled = false;

        });

        imagePreview.addEventListener("error", function () {

            imagePreview.hidden = true;
            placeholder.hidden = false;
            identifyBtn.disabled = true;
            fishImage.value = "";
            fileName.textContent = "";

            errorMessage.textContent =
                "Unable to display the selected image.";

        });

        identifyBtn.addEventListener("click", function () {

    window.location.href = "result.jsp";

});

    </script>

</body>
</html>