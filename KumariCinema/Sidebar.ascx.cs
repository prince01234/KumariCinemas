using System;
using System.IO;
using System.Linq;
using System.Web.UI;

namespace KumariCinema
{
    public partial class Sidebar : UserControl
    {
        private static readonly string[] ReportPages =
        {
            "UserTicket.aspx",
            "TheaterCityHallMovie.aspx",
            "MovieTheatherCityHallOccupancyPerformer.aspx"
        };

        private string CurrentPage
        {
            get { return Path.GetFileName(Request.Url.AbsolutePath) ?? string.Empty; }
        }

        protected string GetActive(string page)
        {
            return string.Equals(CurrentPage, page, StringComparison.OrdinalIgnoreCase) ? "active" : string.Empty;
        }

        protected string GetReportsClass()
        {
            return ReportPages.Any(p => string.Equals(CurrentPage, p, StringComparison.OrdinalIgnoreCase)) ? "active" : string.Empty;
        }

        protected string GetReportsOpen()
        {
            return ReportPages.Any(p => string.Equals(CurrentPage, p, StringComparison.OrdinalIgnoreCase)) ? "open=\"open\"" : string.Empty;
        }
    }
}