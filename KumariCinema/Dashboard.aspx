<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Dashboard.aspx.cs" Inherits="KumariCinema.Dashboard" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Dashboard - Kumari Cinemas</title>
    <link href="Site.css?v=2" rel="stylesheet" type="text/css" />
    <style>
        .dash-stats {
            display: grid;
            grid-template-columns: repeat(3, minmax(0, 1fr));
            gap: 16px;
            margin-bottom: 24px;
        }

        .dash-stat {
            background: #fff;
            border: 1px solid var(--line);
            border-radius: 16px;
            box-shadow: 0 4px 18px rgba(8, 25, 53, .07);
            padding: 22px 24px;
            position: relative;
            overflow: hidden;
        }

            .dash-stat::before {
                content: "";
                position: absolute;
                top: 0;
                left: 0;
                right: 0;
                height: 4px;
            }

        .ds-blue::before { background: linear-gradient(90deg, #2d6dea, #1a56d4); }
        .ds-red::before { background: linear-gradient(90deg, #ff1b44, #d90025); }
        .ds-purple::before { background: linear-gradient(90deg, #8b35f5, #6d20d4); }
        .ds-teal::before { background: linear-gradient(90deg, #0ea5e9, #0284c7); }
        .ds-orange::before { background: linear-gradient(90deg, #f59e0b, #d97706); }
        .ds-green::before { background: linear-gradient(90deg, #10b981, #059669); }

        .dash-stat .ds-label {
            font-size: 12px;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: .07em;
            color: var(--muted);
            margin-bottom: 10px;
        }

        .dash-stat .ds-value {
            display: block;
            font-size: 42px;
            font-weight: 800;
            line-height: 1;
            color: #0f2040;
        }

        .charts-row {
            display: grid;
            grid-template-columns: repeat(2, minmax(0, 1fr));
            gap: 20px;
            margin-bottom: 24px;
        }

        .chart-card {
            background: #fff;
            border: 1px solid var(--line);
            border-radius: 16px;
            box-shadow: 0 4px 18px rgba(8, 25, 53, .07);
            padding: 22px 24px;
        }

            .chart-card h2 {
                font-size: 17px;
                font-weight: 700;
                color: #0f2b58;
                margin-bottom: 18px;
            }

            .chart-card canvas {
                max-height: 280px;
            }

        .quick-links {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 14px;
            margin-top: 8px;
        }

            .quick-links a {
                display: block;
                background: #fff;
                border: 1px solid var(--line);
                border-radius: 14px;
                box-shadow: 0 4px 18px rgba(8, 25, 53, .07);
                text-decoration: none;
                padding: 16px 18px;
                color: var(--text);
                transition: transform .2s ease, box-shadow .2s ease;
            }

                .quick-links a:hover {
                    transform: translateY(-2px);
                    box-shadow: 0 18px 30px rgba(8, 25, 53, .13);
                }

            .quick-links strong { display: block; font-size: 15px; margin-bottom: 4px; }
            .quick-links span { color: var(--muted); font-size: 13px; }

        @media (max-width: 1100px) {
            .dash-stats { grid-template-columns: repeat(2, minmax(0, 1fr)); }
            .charts-row { grid-template-columns: 1fr; }
        }

        @media (max-width: 640px) {
            .dash-stats { grid-template-columns: 1fr; }
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="wrapper">
            <aside class="sidebar">
                <div class="sidebar-header">
                    <h2>Kumari Cinemas</h2>
                </div>
                <ul class="sidebar-nav">
                    <li class="active"><a href="Dashboard.aspx">Dashboard</a></li>
                    <li><a href="User.aspx">User Details</a></li>
                    <li><a href="Theatercityhall.aspx">Theater &amp; Hall</a></li>
                    <li><a href="Movie.aspx">Movie Details</a></li>
                    <li><a href="Showtimes.aspx">Showtime Details</a></li>
                    <li><a href="Ticket.aspx">Ticket Details</a></li>
                    <li>
                        <details class="sidebar-reports" open="open">
                            <summary>Reports</summary>
                            <ul class="sidebar-submenu">
                                <li><a href="UserTicket.aspx">User Ticket Report</a></li>
                                <li><a href="TheaterCityHallMovie.aspx">Theater Movie Report</a></li>
                                <li><a href="MovieTheatherCityHallOccupancyPerformer.aspx">Top Theater Occupancy</a></li>
                            </ul>
                        </details>
                    </li>
                </ul>
            </aside>

            <main class="main-content">
                <section class="page-header">
                    <h1>Dashboard</h1>
                </section>

                <div class="content-area">

                    <%-- Stat Cards --%>
                    <div class="dash-stats">
                        <article class="dash-stat ds-blue">
                            <div class="ds-label">Total Users</div>
                            <asp:Label ID="lblTotalUsers" runat="server" CssClass="ds-value" Text="0"></asp:Label>
                        </article>
                        <article class="dash-stat ds-red">
                            <div class="ds-label">Total Theaters</div>
                            <asp:Label ID="lblTotalTheaters" runat="server" CssClass="ds-value" Text="0"></asp:Label>
                        </article>
                        <article class="dash-stat ds-purple">
                            <div class="ds-label">Total Movies</div>
                            <asp:Label ID="lblTotalMovies" runat="server" CssClass="ds-value" Text="0"></asp:Label>
                        </article>
                        <article class="dash-stat ds-teal">
                            <div class="ds-label">Total Halls</div>
                            <asp:Label ID="lblTotalHalls" runat="server" CssClass="ds-value" Text="0"></asp:Label>
                        </article>
                        <article class="dash-stat ds-orange">
                            <div class="ds-label">Total Showtimes</div>
                            <asp:Label ID="lblTotalShowtimes" runat="server" CssClass="ds-value" Text="0"></asp:Label>
                        </article>
                        <article class="dash-stat ds-green">
                            <div class="ds-label">Total Tickets</div>
                            <asp:Label ID="lblTotalTickets" runat="server" CssClass="ds-value" Text="0"></asp:Label>
                        </article>
                    </div>

                    <%-- Charts --%>
                    <div class="charts-row">
                        <div class="chart-card">
                            <h2>System Overview</h2>
                            <canvas id="chartOverview"></canvas>
                        </div>
                        <div class="chart-card">
                            <h2>Movies by Genre</h2>
                            <canvas id="chartGenre"></canvas>
                        </div>
                    </div>

                    <%-- Quick Access --%>
                    <section>
                        <h2 class="section-title">Quick Access</h2>
                        <div class="quick-links">
                            <a href="User.aspx"><strong>User Details</strong><span>Manage users</span></a>
                            <a href="Theatercityhall.aspx"><strong>Theater &amp; Hall</strong><span>Manage theaters and halls</span></a>
                            <a href="Movie.aspx"><strong>Movie Details</strong><span>Manage movies</span></a>
                            <a href="Showtimes.aspx"><strong>Showtime Details</strong><span>Manage schedules</span></a>
                            <a href="Ticket.aspx"><strong>Ticket Details</strong><span>Manage tickets</span></a>
                            <a href="UserTicket.aspx"><strong>User Ticket Report</strong><span>View ticket reports</span></a>
                        </div>
                    </section>
                </div>
            </main>
        </div>

        <%-- Hidden overview grid kept for designer compatibility --%>
        <asp:GridView ID="gvDashboardOverview" runat="server" Visible="false" AutoGenerateColumns="False" CssClass="grid-view">
            <Columns>
                <asp:BoundField DataField="LABEL" HeaderText="Section" />
                <asp:BoundField DataField="VALUE" HeaderText="Count" />
            </Columns>
        </asp:GridView>

        <asp:SqlDataSource ID="dsUserCount" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>" SelectCommand='SELECT COUNT(*) AS TOTAL FROM "USERS"' />
        <asp:SqlDataSource ID="dsTheaterCount" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>" SelectCommand='SELECT COUNT(*) AS TOTAL FROM "THEATER"' />
        <asp:SqlDataSource ID="dsMovieCount" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>" SelectCommand='SELECT COUNT(*) AS TOTAL FROM "MOVIE"' />
        <asp:SqlDataSource ID="dsShowtimeCount" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>" SelectCommand='SELECT COUNT(*) AS TOTAL FROM "SHOWTIME"' />
        <asp:SqlDataSource ID="dsTicketCount" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>" SelectCommand='SELECT COUNT(*) AS TOTAL FROM "TICKET"' />
        <asp:SqlDataSource ID="dsHallCount" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>" SelectCommand='SELECT COUNT(*) AS TOTAL FROM "HALL"' />
        <asp:SqlDataSource ID="dsGenreCount" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>" SelectCommand='SELECT "GENRE", COUNT(*) AS TOTAL FROM "MOVIE" GROUP BY "GENRE" ORDER BY COUNT(*) DESC' />
    </form>

    <script src="https://cdn.jsdelivr.net/npm/chart.js@4.4.0/dist/chart.umd.min.js"></script>
    <script>
        var overviewData = <%=OverviewData%>;
        var genreLabels  = <%=GenreLabels%>;
        var genreData    = <%=GenreData%>;

        var palette = [
            "rgba(45,109,234,0.82)",
            "rgba(255,27,68,0.82)",
            "rgba(139,53,245,0.82)",
            "rgba(14,165,233,0.82)",
            "rgba(245,158,11,0.82)",
            "rgba(16,185,129,0.82)",
            "rgba(239,68,68,0.82)",
            "rgba(249,115,22,0.82)"
        ];

        new Chart(document.getElementById("chartOverview"), {
            type: "bar",
            data: {
                labels: ["Users", "Theaters", "Movies", "Halls", "Showtimes", "Tickets"],
                datasets: [{
                    label: "Count",
                    data: overviewData,
                    backgroundColor: palette,
                    borderRadius: 8,
                    borderSkipped: false
                }]
            },
            options: {
                responsive: true,
                plugins: { legend: { display: false } },
                scales: {
                    y: { beginAtZero: true, ticks: { stepSize: 1, precision: 0 }, grid: { color: "rgba(0,0,0,.05)" } },
                    x: { grid: { display: false } }
                }
            }
        });

        if (genreData.length > 0) {
            new Chart(document.getElementById("chartGenre"), {
                type: "doughnut",
                data: {
                    labels: genreLabels,
                    datasets: [{
                        data: genreData,
                        backgroundColor: palette,
                        borderWidth: 2,
                        borderColor: "#fff"
                    }]
                },
                options: {
                    responsive: true,
                    plugins: {
                        legend: { position: "bottom", labels: { padding: 16, font: { size: 13 } } }
                    }
                }
            });
        } else {
            document.getElementById("chartGenre").insertAdjacentHTML("afterend",
                "<p style='text-align:center;color:#8295b2;font-size:14px;margin-top:20px'>No genre data available.</p>");
            document.getElementById("chartGenre").style.display = "none";
        }
    </script>
</body>
</html>
