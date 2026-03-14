<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Showtimes.aspx.cs" Inherits="KumariCinema.Showtimes" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Showtime Details - Kumari Cinemas</title>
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
                    <li><a href="Movie.aspx">Movie Details</a></li>
                    <li class="active"><a href="Showtimes.aspx">Showtime Details</a></li>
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
                        <h1>Showtime Details</h1>
                    </div>
                </section>

                <div class="content-area">
                    <section class="intro-banner">
                        <div>
                            <h2 class="section-title">Basic Webform</h2>
                        </div>
                        <div class="intro-badge">Showtime + Pricing Rule</div>
                    </section>

                    <section class="input-form">
                        <h2 class="section-title">Add New Showtime</h2>

                        <div class="form-grid">
                            <div class="field">
                                <span class="field-label">Show ID</span>
                                <asp:TextBox ID="txtShowId" runat="server" CssClass="form-input" TextMode="Number" placeholder="Enter Show ID" />
                            </div>
                            <div class="field">
                                <span class="field-label">Movie ID</span>
                                <asp:TextBox ID="txtMovieId" runat="server" CssClass="form-input" TextMode="Number" placeholder="Select movie" />
                            </div>
                            <div class="field">
                                <span class="field-label">Hall ID</span>
                                <asp:TextBox ID="txtHallId" runat="server" CssClass="form-input" TextMode="Number" placeholder="Select theater" />
                            </div>
                            <div class="field">
                                <span class="field-label">Rule ID</span>
                                <asp:TextBox ID="txtRuleId" runat="server" CssClass="form-input" TextMode="Number" placeholder="Rule ID" />
                            </div>
                            <div class="field">
                                <span class="field-label">Start Time</span>
                                <asp:TextBox ID="txtStartTime" runat="server" CssClass="form-input" TextMode="DateTimeLocal" placeholder="Select time" />
                            </div>
                            <div class="field">
                                <span class="field-label">Base Price</span>
                                <asp:TextBox ID="txtBasePrice" runat="server" CssClass="form-input" TextMode="Number" step="0.01" placeholder="Enter price" />
                            </div>
                        </div>

                        <div class="form-actions">
                            <asp:LinkButton ID="btnInsert" runat="server" CssClass="btn-insert" OnClick="btnInsert_Click">Insert Showtime</asp:LinkButton>
                            <asp:LinkButton ID="btnCancel" runat="server" CssClass="btn-cancel" OnClick="btnCancel_Click" CausesValidation="false">Cancel</asp:LinkButton>
                        </div>

                        <asp:Label ID="lblMessage" runat="server" />
                    </section>

                    <section class="table-card">
                        <div class="table-head">
                            <div>
                                <h2 class="table-title">Showtime Schedule</h2>
                            </div>
                            <div class="intro-badge">Update and Delete</div>
                        </div>

                        <div class="table-shell">
                            <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False"
                                DataKeyNames="SHOW_ID" DataSourceID="SqlDataSource1" CssClass="grid-view"
                                AllowPaging="True" PageSize="8" PagerStyle-CssClass="grid-pager"
                                EmptyDataText="No showtime records are available yet.">
                                <Columns>
                                    <asp:CommandField ShowEditButton="True" ShowDeleteButton="True" />
                                    <asp:BoundField DataField="SHOW_ID" HeaderText="Show ID" ReadOnly="True" SortExpression="SHOW_ID" />
                                    <asp:BoundField DataField="MOVIE_ID" HeaderText="Movie ID" SortExpression="MOVIE_ID" />
                                    <asp:BoundField DataField="HALL_ID" HeaderText="Hall ID" SortExpression="HALL_ID" />
                                    <asp:BoundField DataField="RULE_ID" HeaderText="Rule ID" SortExpression="RULE_ID" />
                                    <asp:BoundField DataField="START_TIME" HeaderText="Start Time" SortExpression="START_TIME" DataFormatString="{0:dd MMM yyyy hh:mm tt}" HtmlEncode="False" />
                                    <asp:BoundField DataField="BASE_PRICE" HeaderText="Base Price" SortExpression="BASE_PRICE" DataFormatString="{0:N2}" HtmlEncode="False" />
                                </Columns>
                            </asp:GridView>
                        </div>
                    </section>

                    <asp:SqlDataSource ID="SqlDataSource1" runat="server"
                        ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
                        ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
                        SelectCommand='SELECT * FROM "SHOWTIME"'
                        InsertCommand='INSERT INTO "SHOWTIME" ("SHOW_ID", "MOVIE_ID", "HALL_ID", "RULE_ID", "START_TIME", "BASE_PRICE") VALUES (:SHOW_ID, :MOVIE_ID, :HALL_ID, :RULE_ID, :START_TIME, :BASE_PRICE)'
                        UpdateCommand='UPDATE "SHOWTIME" SET "MOVIE_ID" = :MOVIE_ID, "HALL_ID" = :HALL_ID, "RULE_ID" = :RULE_ID, "START_TIME" = :START_TIME, "BASE_PRICE" = :BASE_PRICE WHERE "SHOW_ID" = :SHOW_ID'
                        DeleteCommand='DELETE FROM "SHOWTIME" WHERE "SHOW_ID" = :SHOW_ID'
                        OnDeleted="SqlDataSource1_Deleted">
                        <InsertParameters>
                            <asp:Parameter Name="SHOW_ID" Type="Decimal" />
                            <asp:Parameter Name="MOVIE_ID" Type="Decimal" />
                            <asp:Parameter Name="HALL_ID" Type="Decimal" />
                            <asp:Parameter Name="RULE_ID" Type="Decimal" />
                            <asp:Parameter Name="START_TIME" Type="DateTime" />
                            <asp:Parameter Name="BASE_PRICE" Type="Decimal" />
                        </InsertParameters>
                        <UpdateParameters>
                            <asp:Parameter Name="MOVIE_ID" Type="Decimal" />
                            <asp:Parameter Name="HALL_ID" Type="Decimal" />
                            <asp:Parameter Name="RULE_ID" Type="Decimal" />
                            <asp:Parameter Name="START_TIME" Type="DateTime" />
                            <asp:Parameter Name="BASE_PRICE" Type="Decimal" />
                            <asp:Parameter Name="SHOW_ID" Type="Decimal" />
                        </UpdateParameters>
                        <DeleteParameters>
                            <asp:Parameter Name="SHOW_ID" Type="Decimal" />
                        </DeleteParameters>
                    </asp:SqlDataSource>

                    <hr class="section-divider" />

                    <section class="input-form">
                        <h2 class="section-title">Add New Pricing Rule</h2>

                        <div class="form-grid">
                            <div class="field">
                                <span class="field-label">Rule ID</span>
                                <asp:TextBox ID="txtPricingRuleId" runat="server" CssClass="form-input" TextMode="Number" placeholder="Enter Rule ID" />
                            </div>
                            <div class="field">
                                <span class="field-label">Rule Name</span>
                                <asp:TextBox ID="txtPricingRuleName" runat="server" CssClass="form-input" placeholder="Enter rule name" />
                            </div>
                            <div class="field">
                                <span class="field-label">Rule Amount</span>
                                <asp:TextBox ID="txtPricingRuleAmount" runat="server" CssClass="form-input" TextMode="Number" step="0.01" placeholder="Enter amount (+/-)" />
                            </div>
                        </div>

                        <div class="form-actions">
                            <asp:LinkButton ID="btnRuleInsert" runat="server" CssClass="btn-insert" OnClick="btnRuleInsert_Click">Insert Rule</asp:LinkButton>
                            <asp:LinkButton ID="btnRuleCancel" runat="server" CssClass="btn-cancel" OnClick="btnRuleCancel_Click" CausesValidation="false">Cancel</asp:LinkButton>
                        </div>

                        <asp:Label ID="lblRuleMessage" runat="server" />
                    </section>

                    <section class="table-card">
                        <div class="table-head">
                            <div>
                                <h2 class="table-title">Pricing Rules</h2>
                            </div>
                            <div class="intro-badge">Update and Delete</div>
                        </div>

                        <div class="table-shell">
                            <asp:GridView ID="GridViewRule" runat="server" AutoGenerateColumns="False"
                                DataKeyNames="RULE_ID" DataSourceID="SqlDataSourceRule" CssClass="grid-view"
                                AllowPaging="True" PageSize="8" PagerStyle-CssClass="grid-pager"
                                EmptyDataText="No pricing rules are available yet.">
                                <Columns>
                                    <asp:CommandField ShowEditButton="True" ShowDeleteButton="True" />
                                    <asp:BoundField DataField="RULE_ID" HeaderText="Rule ID" ReadOnly="True" SortExpression="RULE_ID" />
                                    <asp:BoundField DataField="RULE_NAME" HeaderText="Rule Name" SortExpression="RULE_NAME" />
                                    <asp:BoundField DataField="RULE_AMOUNT" HeaderText="Rule Amount" SortExpression="RULE_AMOUNT" DataFormatString="{0:N2}" HtmlEncode="False" />
                                </Columns>
                            </asp:GridView>
                        </div>
                    </section>

                    <asp:SqlDataSource ID="SqlDataSourceRule" runat="server"
                        ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
                        ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
                        SelectCommand='SELECT * FROM "PRICING_RULE" ORDER BY "RULE_ID"'
                        InsertCommand='INSERT INTO "PRICING_RULE" ("RULE_ID", "RULE_NAME", "RULE_AMOUNT") VALUES (:RULE_ID, :RULE_NAME, :RULE_AMOUNT)'
                        UpdateCommand='UPDATE "PRICING_RULE" SET "RULE_NAME" = :RULE_NAME, "RULE_AMOUNT" = :RULE_AMOUNT WHERE "RULE_ID" = :RULE_ID'
                        DeleteCommand='DELETE FROM "PRICING_RULE" WHERE "RULE_ID" = :RULE_ID'
                        OnDeleted="SqlDataSourceRule_Deleted">
                        <InsertParameters>
                            <asp:Parameter Name="RULE_ID" Type="Decimal" />
                            <asp:Parameter Name="RULE_NAME" Type="String" />
                            <asp:Parameter Name="RULE_AMOUNT" Type="Decimal" />
                        </InsertParameters>
                        <UpdateParameters>
                            <asp:Parameter Name="RULE_NAME" Type="String" />
                            <asp:Parameter Name="RULE_AMOUNT" Type="Decimal" />
                            <asp:Parameter Name="RULE_ID" Type="Decimal" />
                        </UpdateParameters>
                        <DeleteParameters>
                            <asp:Parameter Name="RULE_ID" Type="Decimal" />
                        </DeleteParameters>
                    </asp:SqlDataSource>
                </div>
            </main>
        </div>
    </form>
</body>
</html>




