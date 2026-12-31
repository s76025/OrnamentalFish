<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    // Search keyword
    String query = request.getParameter("q");

    if (query == null) {
        query = "";
    }

    String keyword = query.trim()
            .toLowerCase(java.util.Locale.ROOT);

    // Escape user input for safe HTML display
    String safeQuery = query.replace("&", "&amp;")
            .replace("<", "&lt;")
            .replace(">", "&gt;")
            .replace("\"", "&quot;")
            .replace("'", "&#39;");

    // Preliminary fish species data

    String[][] fishes = {

        {
            "betta",
            "Betta",
            "Betta splendens",
            "betta.jpg",
            "Tropical freshwater"
        },

        {
            "guppy",
            "Guppy",
            "Poecilia reticulata",
            "guppy.jpg",
            "Tropical freshwater"
        },

        {
            "goldfish",
            "Common Goldfish",
            "Carassius auratus",
            "goldfish.jpg",
            "Coldwater freshwater"
        }

    };

    int count = 0;

    // Count matching species
    for (String[] fish : fishes) {

        String searchable = (fish[1] + " " + fish[2])
                .toLowerCase(java.util.Locale.ROOT);

        if (searchable.contains(keyword)) {

            count++;

        }

    }
%>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Explore Species | OrnamentalFish</title>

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

            <a href="explore.jsp" class="active">
                Explore Species
            </a>

            <a href="assessment.jsp">
                Aquarium Suitability
            </a>

            <a href="manager.jsp" class="manager-link">
                Manager
            </a>

        </nav>

    </header>

    <main class="explore-container">

        <!-- Page Heading -->

        <div class="page-heading">

            <h1>Explore Fish Species</h1>

            <p>
                Browse ornamental fish and discover
                their characteristics and care requirements.
            </p>

        </div>

        <!-- Search Form -->

        <form action="explore.jsp"
              method="get"
              class="search-form">

            <input type="search"
                   name="q"
                   aria-label="Search fish species"
                   value="<%= safeQuery %>"
                   placeholder="Search by common or scientific name...">

            <button type="submit">

                Search

            </button>

            <a href="explore.jsp" class="clear-search">

                Clear

            </a>

        </form>

        <!-- Number of Results -->

        <p class="species-count">

            <%= count %> species found

        </p>

        <!-- Fish Collection -->

        <div class="fish-grid">

            <% for (String[] fish : fishes) {

                String searchable = (fish[1] + " " + fish[2])
                        .toLowerCase(java.util.Locale.ROOT);

                if (searchable.contains(keyword)) {
            %>

            <article class="fish-card">

                <img src="images/<%= fish[3] %>"
                     alt="<%= fish[1] %>">

                <div class="fish-info">

                    <h3><%= fish[1] %></h3>

                    <p class="scientific">

                        <%= fish[2] %>

                    </p>

                    <p class="fish-habitat">

                        <%= fish[4] %>

                    </p>

                    <a href="fishDetails.jsp?species=<%= fish[0] %>">

                        View Details &rarr;

                    </a>

                </div>

            </article>

            <%
                }
            }
            %>

        </div>

        <!-- No Search Results -->

        <% if (count == 0) { %>

            <section class="empty-state">

                <h2>No species found</h2>

                <p>
                    No fish species match your search.
                    Try another common or scientific name.
                </p>

                <a href="explore.jsp" class="btn">

                    View All Species

                </a>

            </section>

        <% } %>

    </main>

    <footer>

        <p>&copy; 2026 OrnamentalFish</p>

        <p>
            Universiti Malaysia Terengganu | Final Year Project
        </p>

    </footer>

</body>

</html>