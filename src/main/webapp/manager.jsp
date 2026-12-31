<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.*"%>

<%!
    // Escape text before displaying it in HTML

    private String escape(String value) {

        if (value == null) {
            return "";
        }

        return value.replace("&", "&amp;")
                .replace("<", "&lt;")
                .replace(">", "&gt;")
                .replace("\"", "&quot;")
                .replace("'", "&#39;");
    }
%>

<%
    // Temporary fish records stored in Java Session

    Map<String, String[]> fishes =
        (Map<String, String[]>) session.getAttribute("fishRecords");

    if (fishes == null) {

        fishes = new LinkedHashMap<>();

        fishes.put("1", new String[]{
            "Betta", "Betta splendens",
            "Tropical freshwater",
            "Specialised betta pellets",
            "20", "28", "6.0", "8.0", "20",
            "Single male"
        });

        fishes.put("2", new String[]{
            "Guppy", "Poecilia reticulata",
            "Tropical freshwater",
            "Flakes, granules and suitable small foods",
            "20", "28", "7.0", "8.0", "45",
            "Small group"
        });

        fishes.put("3", new String[]{
            "Common Goldfish", "Carassius auratus",
            "Coldwater freshwater",
            "Specialised goldfish flakes or pellets",
            "4", "25", "6.0", "8.0", "100",
            "One adult"
        });

        session.setAttribute("fishRecords", fishes);
    }

    String[] fields = {
        "name", "scientificName", "habitat", "diet",
        "minTemp", "maxTemp", "minPH", "maxPH",
        "tankSize", "stocking"
    };

    String[] labels = {
        "Common Name", "Scientific Name", "Habitat", "Diet",
        "Minimum Temperature (°C)", "Maximum Temperature (°C)",
        "Minimum pH", "Maximum pH",
        "Minimum Tank Volume (L)", "Stocking Assumption"
    };

    String error = "";

    // Form submission

    if ("POST".equals(request.getMethod())) {

        String action = request.getParameter("action");
        String id = request.getParameter("id");

        if ("delete".equals(action)) {

            if (fishes.containsKey(id)) {

                fishes.remove(id);

                response.sendRedirect("manager.jsp");
                return;

            } else {

                error = "Fish record not found.";

            }

        } else if ("save".equals(action)) {

            String[] record = new String[fields.length];

            boolean valid = true;

            for (int i = 0; i < fields.length; i++) {

                String value = request.getParameter(fields[i]);

                record[i] = value == null ? "" : value.trim();

                if (record[i].isEmpty()
                        || record[i].length() > 300) {

                    valid = false;

                    error = "Please complete all fields correctly.";
                }
            }

            if (valid) {

                try {

                    double minTemp = Double.parseDouble(record[4]);
                    double maxTemp = Double.parseDouble(record[5]);
                    double minPH = Double.parseDouble(record[6]);
                    double maxPH = Double.parseDouble(record[7]);
                    double tank = Double.parseDouble(record[8]);

                    if (!Double.isFinite(minTemp)
                            || !Double.isFinite(maxTemp)
                            || !Double.isFinite(minPH)
                            || !Double.isFinite(maxPH)
                            || !Double.isFinite(tank)
                            || minTemp < 0
                            || maxTemp > 50
                            || minTemp > maxTemp
                            || minPH < 0
                            || maxPH > 14
                            || minPH > maxPH
                            || tank <= 0) {

                        valid = false;

                        error = "Please enter valid care requirements.";

                    }

                } catch (NumberFormatException e) {

                    valid = false;

                    error = "Care requirement values must be numbers.";

                }
            }

            if (valid) {

                if (id == null || id.isEmpty()) {

                    // CREATE
                    fishes.put(UUID.randomUUID().toString(), record);

                } else if (fishes.containsKey(id)) {

                    // UPDATE
                    fishes.put(id, record);

                } else {

                    valid = false;

                    error = "Fish record not found.";

                }

                if (valid) {

                    response.sendRedirect("manager.jsp");
                    return;

                }
            }
        }
    }

    // Retrieve fish record for editing

    String editId = request.getParameter("edit");

    String[] editing = fishes.get(editId);

    boolean editMode = editing != null;
%>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Manager | OrnamentalFish</title>

    <link rel="stylesheet" href="css/style.css">

</head>

<body>

    <!-- Manager Navigation -->

    <header class="navbar">

        <div class="logo">
            Ornamental<span>Fish</span>
        </div>

        <nav>

            <a href="manager.jsp" class="active">
                Manage Fish Information
            </a>

            <a href="index.jsp">
                View Website
            </a>

        </nav>

    </header>

    <main class="manager-container">

        <div class="page-heading">

            <h1>Manage Fish Information</h1>

            <p>Fish Information Manager</p>

        </div>

        <!-- Prototype Notice -->

        <div class="demo-notice">

            Local prototype only. Manager authentication
            and database integration are not enabled.

        </div>

        <!-- Total Records -->

        <div class="manager-summary">

            <p>Total Fish Species</p>

            <h2><%= fishes.size() %></h2>

        </div>

        <!-- Error Message -->

        <% if (!error.isEmpty()) { %>

            <p class="error-message">

                <%= escape(error) %>

            </p>

        <% } %>

        <!-- Fish Information Table -->

        <section class="manager-panel">

            <div class="manager-heading">

                <h2>Fish Species Records</h2>

                <a href="manager.jsp#fishForm" class="btn">
                    + Add Fish
                </a>

            </div>

            <div class="manager-table-wrapper">

                <table class="manager-table">

                    <thead>

                        <tr>

                            <th>Common Name</th>

                            <th>Scientific Name</th>

                            <th>Temperature</th>

                            <th>pH</th>

                            <th>Tank Volume</th>

                            <th>Actions</th>

                        </tr>

                    </thead>

                    <tbody>

                        <% for (Map.Entry<String, String[]> entry
                                : fishes.entrySet()) {

                            String[] fish = entry.getValue();

                        %>

                        <tr>

                            <td><%= escape(fish[0]) %></td>

                            <td><i><%= escape(fish[1]) %></i></td>

                            <td>

                                <%= escape(fish[4]) %> -
                                <%= escape(fish[5]) %> °C

                            </td>

                            <td>

                                <%= escape(fish[6]) %> -
                                <%= escape(fish[7]) %>

                            </td>

                            <td><%= escape(fish[8]) %> L</td>

                            <td>

                                <div class="manager-actions">

                                    <a class="edit-btn"
                                       href="manager.jsp?edit=<%= entry.getKey() %>#fishForm">

                                        Edit

                                    </a>

                                    <form action="manager.jsp"
                                          method="post"
                                          onsubmit="return confirm('Delete this fish record?');">

                                        <input type="hidden"
                                               name="action"
                                               value="delete">

                                        <input type="hidden"
                                               name="id"
                                               value="<%= entry.getKey() %>">

                                        <button type="submit"
                                                class="delete-btn">

                                            Delete

                                        </button>

                                    </form>

                                </div>

                            </td>

                        </tr>

                        <% } %>

                        <% if (fishes.isEmpty()) { %>

                            <tr>

                                <td colspan="6">
                                    No fish records available.
                                </td>

                            </tr>

                        <% } %>

                    </tbody>

                </table>

            </div>

        </section>

        <!-- Add or Edit Form -->

        <section id="fishForm" class="manager-panel">

            <h2>

                <%= editMode
                    ? "Edit Fish Information"
                    : "Add Fish Information" %>

            </h2>

            <form action="manager.jsp" method="post">

                <input type="hidden"
                       name="action"
                       value="save">

                <input type="hidden"
                       name="id"
                       value="<%= editMode ? escape(editId) : "" %>">

                <div class="manager-form-grid">

                    <% for (int i = 0; i < fields.length; i++) { %>

                        <div class="form-group">

                            <label for="<%= fields[i] %>">

                                <%= labels[i] %>

                            </label>

                            <input type="<%= i >= 4 && i <= 8
                                            ? "number" : "text" %>"
                                   step="any"
                                   id="<%= fields[i] %>"
                                   name="<%= fields[i] %>"
                                   value="<%= editMode
                                       ? escape(editing[i]) : "" %>"
                                   required>

                        </div>

                    <% } %>

                </div>

                <button type="submit" class="assess-btn">

                    <%= editMode
                        ? "Update Fish Information"
                        : "Save Fish Information" %>

                </button>

                <% if (editMode) { %>

                    <a href="manager.jsp#fishForm"
                       class="back-link">

                        Cancel Editing

                    </a>

                <% } %>

            </form>

        </section>

    </main>

    <footer>

        <p>&copy; 2026 OrnamentalFish</p>

        <p>Fish Information Management</p>

    </footer>

</body>
</html>