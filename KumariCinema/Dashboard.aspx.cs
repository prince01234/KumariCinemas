using System;
using System.Collections.Generic;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace KumariCinema
{
    public partial class Dashboard : Page
    {
        protected string OverviewData = "[]";
        protected string GenreLabels  = "[]";
        protected string GenreData    = "[]";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadStatistics();
                LoadGenreData();
            }
        }

        private void LoadStatistics()
        {
            string totalUsers     = GetCount(dsUserCount);
            string totalTheaters  = GetCount(dsTheaterCount);
            string totalMovies    = GetCount(dsMovieCount);
            string totalShowtimes = GetCount(dsShowtimeCount);
            string totalTickets   = GetCount(dsTicketCount);
            string totalHalls     = GetCount(dsHallCount);

            lblTotalUsers.Text     = totalUsers;
            lblTotalTheaters.Text  = totalTheaters;
            lblTotalMovies.Text    = totalMovies;
            lblTotalShowtimes.Text = totalShowtimes;
            lblTotalTickets.Text   = totalTickets;
            lblTotalHalls.Text     = totalHalls;

            OverviewData = string.Format("[{0},{1},{2},{3},{4},{5}]",
                totalUsers, totalTheaters, totalMovies, totalHalls, totalShowtimes, totalTickets);
        }

        private void LoadGenreData()
        {
            DataView dv = null;
            try { dv = (DataView)dsGenreCount.Select(DataSourceSelectArguments.Empty); }
            catch { }

            var labels = new List<string>();
            var data   = new List<string>();

            if (dv != null)
            {
                foreach (DataRowView row in dv)
                {
                    string genre = (row["GENRE"] ?? "Unknown").ToString();
                    labels.Add("\"" + genre.Replace("\\", "\\\\").Replace("\"", "\\\"") + "\"");
                    data.Add(row["TOTAL"].ToString());
                }
            }

            GenreLabels = "[" + string.Join(",", labels) + "]";
            GenreData   = "[" + string.Join(",", data)   + "]";
        }

        private string GetCount(SqlDataSource dataSource)
        {
            try
            {
                DataView dv = (DataView)dataSource.Select(DataSourceSelectArguments.Empty);
                if (dv != null && dv.Count > 0)
                {
                    object value = dv[0]["TOTAL"];
                    return value != null ? value.ToString() : "0";
                }
            }
            catch { }
            return "0";
        }
    }
}