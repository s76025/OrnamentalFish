<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    String species = request.getParameter("species");

    if (species == null) {
        species = "guppy";
    }

    String fishName = "";
    String stocking = "";

    double minTemp = 0;
    double maxTemp = 0;
    double minPH = 0;
    double maxPH = 0;
    double minTank = 0;

    boolean validSpecies = true;

    // Care requirements

    switch (species) {

        case "guppy":

            fishName = "Guppy";
            minTemp = 20;
            maxTemp = 28;
            minPH = 7.0;
            maxPH = 8.0;
            minTank = 45;
            stocking = "Small group";
            break;

        case "betta":

            fishName = "Betta";
            minTemp = 20;
            maxTemp = 28;
            minPH = 6.0;
            maxPH = 8.0;
            minTank = 20;
            stocking = "Single male";
            break;

        case "goldfish":

            fishName = "Common Goldfish";
            minTemp = 4;
            maxTemp = 25;
            minPH = 6.0;
            maxPH = 8.0;
            minTank = 100;
            stocking = "One adult";
            break;

        default:

            validSpecies = false;

    }

    // Assessment variables

    boolean submitted = "POST".equals(request.getMethod());

    boolean validInput = false;
    boolean tempSuitable = false;
    boolean phSuitable = false;
    boolean tankSuitable = false;
    boolean suitable = false;

    double waterTemp = 0;
    double waterPH = 0;
    double tankVolume = 0;

    String error = "";

    if (submitted) {

        try {

            waterTemp = Double.parseDouble(
                    request.getParameter("waterTemp"));

            waterPH = Double.parseDouble(
                    request.getParameter("waterPH"));

            tankVolume = Double.parseDouble(
                    request.getParameter("tankVolume"));

            // Input validation

            if (!validSpecies
                    || !Double.isFinite(waterTemp)
                    || !Double.isFinite(waterPH)
                    || !Double.isFinite(tankVolume)
                    || waterTemp < 0
                    || waterTemp > 50
                    || waterPH < 0
                    || waterPH > 14
                    || tankVolume <= 0) {

                error = "Please enter valid aquarium conditions.";

            } else {

                validInput = true;

                // Rule-based logic

                tempSuitable = waterTemp >= minTemp
                        && waterTemp <= maxTemp;

                phSuitable = waterPH >= minPH
                        && waterPH <= maxPH;

                tankSuitable = tankVolume >= minTank;

                suitable = tempSuitable
                        && phSuitable
                        && tankSuitable;

            }

        } catch (Exception e) {

            error = "Please complete all fields with valid numbers.";

        }
    }
%>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Aquarium Suitability | OrnamentalFish</title>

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
            <a href="explore.jsp">Explore Species</a>
            <a href="assessment.jsp" class="active">
                Aquarium Suitability
            </a>
            <a href="manager.jsp" class="manager-link">
                Manager
            </a>
        </nav>

    </header>

    <main class="assessment-container">

        <div class="page-heading">

            <h1>Aquarium Suitability</h1>

            <p>
                Compare your aquarium conditions with
                the selected fish species' care requirements.
            </p>

        </div>

        <!-- Assessment Form -->

        <section class="assessment-form">

            <form action="assessment.jsp" method="post">

                <div class="form-group">

                    <label for="species">Fish Species</label>

                    <select name="species" id="species" required>

                        <option value="guppy"
                            <%= "guppy".equals(species)
                                ? "selected" : "" %>>

                            Guppy

                        </option>

                        <option value="betta"
                            <%= "betta".equals(species)
                                ? "selected" : "" %>>

                            Betta

                        </option>

                        <option value="goldfish"
                            <%= "goldfish".equals(species)
                                ? "selected" : "" %>>

                            Common Goldfish

                        </option>

                    </select>

                </div>

                <div class="assessment-input-grid">

                    <div class="form-group">

                        <label for="tankVolume">
                            Tank Volume (L)
                        </label>

                        <input type="number"
                               id="tankVolume"
                               name="tankVolume"
                               min="0.01"
                               step="any"
                               value="<%= validInput
                                   ? tankVolume : "" %>"
                               placeholder="e.g. 50"
                               required>

                    </div>

                    <div class="form-group">

                        <label for="waterTemp">
                            Water Temperature (°C)
                        </label>

                        <input type="number"
                               id="waterTemp"
                               name="waterTemp"
                               min="0"
                               max="50"
                               step="any"
                               value="<%= validInput
                                   ? waterTemp : "" %>"
                               placeholder="e.g. 25"
                               required>

                    </div>

                    <div class="form-group">

                        <label for="waterPH">
                            Water pH
                        </label>

                        <input type="number"
                               id="waterPH"
                               name="waterPH"
                               min="0"
                               max="14"
                               step="any"
                               value="<%= validInput
                                   ? waterPH : "" %>"
                               placeholder="e.g. 7.5"
                               required>

                    </div>

                </div>

                <button type="submit" class="assess-btn">

                    Assess Suitability

                </button>

            </form>

            <% if (!error.isEmpty()) { %>

                <p class="error-message">
                    <%= error %>
                </p>

            <% } %>

        </section>


        <!-- Assessment Result -->

        <% if (submitted && validInput) { %>

        <section class="assessment-result">

            <h2>Assessment Result</h2>

            <p class="assessment-species">

                <%= fishName %> | <%= stocking %>

            </p>

            <div class="assessment-status
                <%= suitable ? "status-pass" : "status-review" %>">

                <%= suitable
                    ? "Matches Selected Guidelines"
                    : "Some Conditions Need Review" %>

            </div>

            <div class="assessment-table-wrapper">

                <table class="assessment-table">

                    <thead>

                        <tr>
                            <th>Parameter</th>
                            <th>Your Aquarium</th>
                            <th>Guideline</th>
                            <th>Status</th>
                        </tr>

                    </thead>

                    <tbody>

                        <tr>

                            <td>Tank Volume</td>

                            <td><%= tankVolume %> L</td>

                            <td>Minimum <%= minTank %> L</td>

                            <td class="<%= tankSuitable
                                ? "text-pass" : "text-review" %>">

                                <%= tankSuitable
                                    ? "Pass" : "Review" %>

                            </td>

                        </tr>

                        <tr>

                            <td>Temperature</td>

                            <td><%= waterTemp %> °C</td>

                            <td>
                                <%= minTemp %> -
                                <%= maxTemp %> °C
                            </td>

                            <td class="<%= tempSuitable
                                ? "text-pass" : "text-review" %>">

                                <%= tempSuitable
                                    ? "Pass" : "Review" %>

                            </td>

                        </tr>

                        <tr>

                            <td>Water pH</td>

                            <td><%= waterPH %></td>

                            <td>
                                <%= minPH %> -
                                <%= maxPH %>
                            </td>

                            <td class="<%= phSuitable
                                ? "text-pass" : "text-review" %>">

                                <%= phSuitable
                                    ? "Pass" : "Review" %>

                            </td>

                        </tr>

                    </tbody>

                </table>

            </div>

            <!-- Recommendations -->

            <div class="recommendation-box">

                <h3>Recommendations</h3>

                <% if (suitable) { %>

                    <p>
                        Your entered conditions match the
                        selected preliminary guidelines.
                    </p>

                <% } else { %>

                    <ul>

                        <% if (!tankSuitable) { %>

                            <li>
                                Review your aquarium volume
                                against the minimum guideline.
                            </li>

                        <% } %>

                        <% if (!tempSuitable) { %>

                            <li>
                                Review the water temperature.
                                Avoid sudden temperature changes.
                            </li>

                        <% } %>

                        <% if (!phSuitable) { %>

                            <li>
                                Review the pH level with an
                                aquarium specialist before
                                making adjustments.
                            </li>

                        <% } %>

                    </ul>

                <% } %>

            </div>

            <p class="reference-note">

                Based on preliminary OATA care guidelines.
                This assessment checks only three parameters
                and does not guarantee overall aquarium suitability.
                Expert validation is pending.

            </p>

        </section>

        <% } %>

    </main>

    <footer>

        <p>&copy; 2026 OrnamentalFish</p>

        <p>Universiti Malaysia Terengganu | Final Year Project</p>

    </footer>

</body>
</html>