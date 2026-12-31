<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>OrnamentalFish | Home</title>

    <link rel="stylesheet" href="css/style.css">
</head>

<body>

    <!-- Navigation -->
    <header class="navbar">

        <div class="logo">
            Ornamental<span>Fish</span>
        </div>

        <nav>
            <a href="index.jsp" class="active">Home</a>
            <a href="recognition.jsp">Identify Fish</a>
            <a href="explore.jsp">Explore Species</a>
            <a href="assessment.jsp">Aquarium Suitability</a>
            <a href="manager.jsp" class="manager-link">Manager</a>
        </nav>

    </header>

    <main>

        <!-- Hero Section -->
        <section class="hero">

            <div class="hero-content">

                <p class="eyebrow">ORNAMENTAL FISH GUIDE</p>

                <h1>Discover the world beneath the surface.</h1>

                <p class="description">
                    Identify ornamental fish species, explore their
                    characteristics and discover suitable aquarium
                    conditions for your fish.
                </p>

                <a href="recognition.jsp" class="btn">
                    Identify a Fish &rarr;
                </a>

                <a href="explore.jsp" class="text-link">
                    Explore species
                </a>

            </div>

            <div class="hero-image">
                <img src="images/betta.jpg" alt="Betta fish">
            </div>

        </section>

        <!-- Fish Collection -->
        <section class="species-section">

            <div class="section-heading">
                <h2>Explore Fish Species</h2>

                <a href="explore.jsp">View all species &rarr;</a>
            </div>

            <div class="fish-grid">

                <article class="fish-card">
                    <img src="images/betta.jpg" alt="Betta fish">

                    <div class="fish-info">
                        <h3>Betta</h3>
                        <p class="scientific">Betta splendens</p>

                        <a href="fishDetails.jsp?species=betta">
                            View details &rarr;
                        </a>
                    </div>
                </article>

                <article class="fish-card">
                    <img src="images/guppy.jpg" alt="Guppy fish">

                    <div class="fish-info">
                        <h3>Guppy</h3>
                        <p class="scientific">Poecilia reticulata</p>

                        <a href="fishDetails.jsp?species=guppy">
                            View details &rarr;
                        </a>
                    </div>
                </article>

                <article class="fish-card">
                    <img src="images/goldfish.jpg" alt="Goldfish">

                    <div class="fish-info">
                        <h3>Goldfish</h3>
                        <p class="scientific">Carassius auratus</p>

                        <a href="fishDetails.jsp?species=goldfish">
                            View details &rarr;
                        </a>
                    </div>
                </article>

            </div>

        </section>

        <!-- Aquarium Suitability -->
        <section class="aquarium-section">

            <div>
                <h2>Is your aquarium suitable?</h2>

                <p>
                    Assess your aquarium conditions based on
                    the selected fish species and its care requirements.
                </p>
            </div>

            <a href="assessment.jsp" class="btn">
                Check Suitability &rarr;
            </a>

        </section>

    </main>

    <!-- Footer -->
    <footer>
        <p>&copy; 2026 OrnamentalFish</p>
        <p>Universiti Malaysia Terengganu | Final Year Project</p>
    </footer>

</body>
</html>