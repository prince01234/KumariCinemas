<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Movie.aspx.cs" Inherits="KumariCinema.Movie" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Movie Details - Kumari Cinemas</title>
    <link href="Site.css?v=2" rel="stylesheet" type="text/css" />
</head>
<body>
    <form id="form1" runat="server">
        <div class="wrapper">
            <aside class="sidebar">
                <div class="sidebar-header">
                    <h2>Kumari Cinemas</h2>
                    <p>Admin Panel</p>
                </div>
                <ul class="sidebar-nav">
                    <li><a href="Dashboard.aspx">Dashboard</a></li>
                    <li><a href="User.aspx">User Details</a></li>
                    <li><a href="Theatercityhall.aspx">Theater & Hall</a></li>
                    <li class="active"><a href="Movie.aspx">Movie Details</a></li>
                    <li><a href="Showtimes.aspx">Showtime Details</a></li>
                    <li><a href="Ticket.aspx">Ticket Details</a></li>
                    <li>
                        <details class="sidebar-reports">
                            <summary>Reports</summary>
                            <ul class="sidebar-submenu">
                                <li><a href="UserTicket.aspx">User Ticket Report</a></li>
                                <li><a href="TheaterCityHallMovie.aspx">Theater Movie Report</a></li>
                                <li><a href="MovieTheatherCityHallOccupancyPerformer.aspx">Top Theater Occupancy</a></li>
                            </ul>
                        </details>
                    </li>
                </ul>
                <div class="sidebar-footer"></div>
            </aside>

            <main class="main-content">
                <section class="page-header">
                    <div>
                        <h1>Movie Details</h1>
                    </div>
                </section>

                <div class="content-area">
                    <section class="intro-banner">
                        <div>
                            <h2 class="section-title">Basic Webform</h2>
                            
                        </div>
                        <div class="intro-badge">Movie Details</div>
                    </section>

                    <section class="input-form">
                        <h2 class="section-title">Add New Movie</h2>

                        <div class="form-grid">
                            <div class="field">
                                <span class="field-label">Movie ID</span>
                                <asp:TextBox ID="txtMovieId" runat="server" CssClass="form-input" TextMode="Number" placeholder="Enter Movie ID" />
                            </div>
                            <div class="field">
                                <span class="field-label">Title</span>
                                <asp:TextBox ID="txtTitle" runat="server" CssClass="form-input" placeholder="Enter movie name" />
                            </div>
                            <div class="field">
                                <span class="field-label">Release Date</span>
                                <asp:TextBox ID="txtReleaseDate" runat="server" CssClass="form-input" TextMode="Date" placeholder="mm/dd/yyyy" />
                            </div>
                            <div class="field">
                                <span class="field-label">Duration</span>
                                <asp:TextBox ID="txtDuration" runat="server" CssClass="form-input" placeholder="e.g. 120 mins" />
                            </div>
                            <div class="field">
                                <span class="field-label">Genre</span>
                                <asp:TextBox ID="txtGenre" runat="server" CssClass="form-input" placeholder="Select genre" />
                            </div>
                        </div>

                        <div class="form-actions">
                            <asp:LinkButton ID="btnInsert" runat="server" CssClass="btn-insert" OnClick="btnInsert_Click">Insert Movie</asp:LinkButton>
                            <asp:LinkButton ID="btnCancel" runat="server" CssClass="btn-cancel" OnClick="btnCancel_Click" CausesValidation="false">Cancel</asp:LinkButton>
                        </div>

                        <asp:Label ID="lblMessage" runat="server" />
                    </section>

                    <section class="table-card">
                        <div class="table-head">
                            <div>
                                <h2 class="table-title">Movie Directory</h2>
                            </div>
                            <div class="intro-badge">Update and Delete</div>
                        </div>

                        <div class="table-shell">
                            <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False"
                                DataKeyNames="MOVIE_ID" DataSourceID="SqlDataSource1" CssClass="grid-view"
                                AllowPaging="True" PageSize="8" PagerStyle-CssClass="grid-pager"
                                EmptyDataText="No movie records are available yet.">
                                <Columns>
                                    <asp:CommandField ShowEditButton="True" ShowDeleteButton="True" />
                                    <asp:BoundField DataField="MOVIE_ID" HeaderText="Movie ID" ReadOnly="True" SortExpression="MOVIE_ID" />
                                    <asp:BoundField DataField="TITLE" HeaderText="Title" SortExpression="TITLE" />
                                    <asp:BoundField DataField="RELEASE_DATE" HeaderText="Release Date" SortExpression="RELEASE_DATE" DataFormatString="{0:dd MMM yyyy}" HtmlEncode="False" />
                                    <asp:BoundField DataField="DURATION" HeaderText="Duration" SortExpression="DURATION" />
                                    <asp:BoundField DataField="GENRE" HeaderText="Genre" SortExpression="GENRE" />
                                </Columns>
                            </asp:GridView>
                        </div>
                    </section>

                    <asp:SqlDataSource ID="SqlDataSource1" runat="server"
                        ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
                        ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
                        SelectCommand='SELECT * FROM "MOVIE"'
                        InsertCommand='INSERT INTO "MOVIE" ("MOVIE_ID", "TITLE", "RELEASE_DATE", "DURATION", "GENRE") VALUES (:MOVIE_ID, :TITLE, :RELEASE_DATE, :DURATION, :GENRE)'
                        UpdateCommand='UPDATE "MOVIE" SET "TITLE" = :TITLE, "RELEASE_DATE" = :RELEASE_DATE, "DURATION" = :DURATION, "GENRE" = :GENRE WHERE "MOVIE_ID" = :MOVIE_ID'
                        DeleteCommand='DELETE FROM "MOVIE" WHERE "MOVIE_ID" = :MOVIE_ID'
                        OnDeleted="SqlDataSource1_Deleted">
                        <InsertParameters>
                            <asp:Parameter Name="MOVIE_ID" Type="Decimal" />
                            <asp:Parameter Name="TITLE" Type="String" />
                            <asp:Parameter Name="RELEASE_DATE" Type="DateTime" />
                            <asp:Parameter Name="DURATION" Type="String" />
                            <asp:Parameter Name="GENRE" Type="String" />
                        </InsertParameters>
                        <UpdateParameters>
                            <asp:Parameter Name="TITLE" Type="String" />
                            <asp:Parameter Name="RELEASE_DATE" Type="DateTime" />
                            <asp:Parameter Name="DURATION" Type="String" />
                            <asp:Parameter Name="GENRE" Type="String" />
                            <asp:Parameter Name="MOVIE_ID" Type="Decimal" />
                        </UpdateParameters>
                        <DeleteParameters>
                            <asp:Parameter Name="MOVIE_ID" Type="Decimal" />
                        </DeleteParameters>
                    </asp:SqlDataSource>
                </div>
            </main>
        </div>
    </form>
</body>
</html>




