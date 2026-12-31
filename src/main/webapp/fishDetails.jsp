<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    String species = request.getParameter("species");

    String name = "";
    String scientificName = "";
    String image = "";
    String habitat = "";
    String description = "";
    String temperature = "";
    String ph = "";
    String tankSize = "";
    String diet = "";
    String care = "";
    String source = "";

    boolean found = true;

    if ("guppy".equals(species)) {

        name = "Guppy";
        scientificName = "Poecilia reticulata";
        image = "guppy.jpg";
        habitat = "Tropical freshwater";

        description = "A small and colourful livebearing fish "
                + "commonly kept in freshwater aquariums.";

        temperature = "20 - 28 °C";
        ph = "7.0 - 8.0";
        tankSize = "45 L (small group)";

        diet = "Omnivorous. Suitable flakes, granules "
                + "and small live or frozen foods.";

        care = "Provide filtration, plants, swimming space "
                + "and a gentle water current.";

        source = "https://ornamentalfish.org/what-we-do/"
                + "advice-information/care-sheets/"
                + "caresheets-tropical-freshwater-fish/"
                + "how-to-look-after-guppies-and-mollies/";

    } else if ("betta".equals(species)) {

        name = "Betta";
        scientificName = "Betta splendens";
        image = "betta.jpg";
        habitat = "Tropical freshwater";

        description = "A fish known for its distinctive "
                + "colours and flowing fins.";

        temperature = "20 - 28 °C";
        ph = "6.0 - 8.0";
        tankSize = "20 L (single male)";

        diet = "Specialised betta pellets and suitable "
                + "small live or frozen foods.";

        care = "Provide filtration, gentle water flow "
                + "and shelter. Avoid housing two males together.";

        source = "https://ornamentalfish.org/what-we-do/"
                + "advice-information/care-sheets/"
                + "caresheets-tropical-freshwater-fish/"
                + "how-to-look-after-siamese-fighting-fish-bettas/";

    } else if ("goldfish".equals(species)) {

        name = "Common Goldfish";
        scientificName = "Carassius auratus";
        image = "goldfish.jpg";
        habitat = "Coldwater freshwater";

        description = "An ornamental fish available in "
                + "various colours and body forms.";

        temperature = "4 - 25 °C (broad guideline)";
        ph = "6.0 - 8.0";
        tankSize = "100 L (one adult)";

        diet = "Specialised goldfish flakes or pellets.";

        care = "Provide adequate filtration and swimming space. "
                + "Avoid sudden water temperature changes.";

        source = "https://ornamentalfish.org/what-we-do/"
                + "advice-information/care-sheets/"
                + "caresheets-coldwater-fish/"
                + "how-to-look-after-goldfish-in-an-aquarium-fishtank/";

    } else {

        found = false;
        response.setStatus(404);

    }
%>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Fish Details | OrnamentalFish</title>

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
            <a href="recognition.jsp">Identify Fish</a>
            <a href="explore.jsp" class="active">Explore Species</a>
            <a href="assessment.jsp">Aquarium Suitability</a>
            <a href="manager.jsp" class="manager-link">Manager</a>
        </nav>

    </header>

    <main class="details-container">

        <% if (found) { %>

        <!-- Species Overview -->

        <section class="species-overview">

            <div class="species-photo">

                <img src="images/<%= image %>"
                     alt="<%= name %>">

            </div>

            <div class="species-profile">

                <p class="result-label">Species Information</p>

                <h1><%= name %></h1>

                <p class="result-scientific">
                    <%= scientificName %>
                </p>

                <p class="habitat-type">
                    <%= habitat %>
                </p>

                <p class="species-description">
                    <%= description %>
                </p>

            </div>

        </section>

        <!-- Care Requirements -->

        <section class="care-section">

            <h2>Basic Care Requirements</h2>

            <div class="care-grid">

                <div class="care-item">

                    <p>Water Temperature</p>

                    <h3><%= temperature %></h3>

                </div>

                <div class="care-item">

                    <p>Water pH</p>

                    <h3><%= ph %></h3>

                </div>

                <div class="care-item">

                    <p>Minimum Tank Volume</p>

                    <h3><%= tankSize %></h3>

                </div>

            </div>

        </section>

        <!-- Diet and Additional Care -->

        <section class="additional-care">

            <div class="care-panel">

                <h3>Diet &amp; Feeding</h3>

                <p><%= diet %></p>

            </div>

            <div class="care-panel">

                <h3>Aquarium Care</h3>

                <p><%= care %></p>

            </div>

        </section>

        <!-- Assessment Button -->

        <section class="species-assessment">

            <h2>Is your aquarium suitable?</h2>

            <p>
                Compare selected aquarium conditions
                with this species' care requirements.
            </p>

            <a href="assessment.jsp?species=<%= species %>"
               class="btn">

                Check Aquarium Suitability &rarr;

            </a>

        </section>

        <!-- Source -->

        <p class="reference-note">

            Reference:

            <a href="<%= source %>"
               target="_blank"
               rel="noopener noreferrer">

                Ornamental Aquatic Trade Association (OATA)

            </a>

            <br>

            Preliminary FYP data pending expert validation.
            These guidelines do not cover every care requirement.

        </p>

        <a href="index.jsp" class="back-link">
            &larr; Back to Home
        </a>

        <% } else { %>

            <h1>Fish Species Not Found</h1>

            <p>The requested species is not available.</p>

            <a href="index.jsp" class="back-link">
                &larr; Back to Home
            </a>

        <% } %>

    </main>

    <footer>

        <p>&copy; 2026 OrnamentalFish</p>

        <p>Universiti Malaysia Terengganu | Final Year Project</p>

    </footer>

</body>
</html>