<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Recognition Result | OrnamentalFish</title>

    <link rel="stylesheet" href="css/style.css">
</head>

<body>

    <!-- Navigation -->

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

    <main class="result-container">

        <div class="page-heading">

            <h1>Identification Result</h1>

            <p>View the fish species recognition result.</p>

        </div>

        <!-- Prototype Status -->

        <div class="demo-notice">
            Sample result for prototype demonstration.
            Recognition model is not connected yet.
        </div>

        <section class="result-grid">

            <!-- Reference Fish Image -->

            <div class="result-image">

                <img src="images/guppy.jpg"
                     alt="Guppy reference image">

                <p>Reference image</p>

            </div>

            <!-- Recognition Information -->

            <div class="result-information">

                <p class="result-label">Example Fish Species</p>

                <h2>Guppy</h2>

                <p class="result-scientific">
                    Poecilia reticulata
                </p>

                <div class="confidence-section">

                    <p class="result-label">
                        Recognition Confidence
                    </p>

                    <h3>Not available</h3>

                    <p class="confidence-note">
                        Confidence score will be generated
                        by the trained recognition model.
                    </p>

                </div>

                <div class="result-actions">

                    <a href="fishDetails.jsp?species=guppy"
                       class="btn">
                        View Fish Details
                    </a>

                    <a href="assessment.jsp?species=guppy"
                       class="outline-btn">
                        Check Aquarium Suitability
                    </a>

                </div>

            </div>

        </section>

        <a href="recognition.jsp" class="back-link">
            &larr; Identify Another Fish
        </a>

    </main>

    <footer>

        <p>&copy; 2026 OrnamentalFish</p>

        <p>
            Universiti Malaysia Terengganu | Final Year Project
        </p>

    </footer>

</body>
</html>