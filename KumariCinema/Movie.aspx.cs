using System;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace KumariCinema
{
    public partial class Movie : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnInsert_Click(object sender, EventArgs e)
        {
            string movieId;
            string title;
            string releaseDate;
            string duration;
            string genre;

            if (!TryGetFormValues(out movieId, out title, out releaseDate, out duration, out genre))
            {
                return;
            }

            try
            {
                SqlDataSource1.InsertParameters["MOVIE_ID"].DefaultValue = movieId;
                SqlDataSource1.InsertParameters["TITLE"].DefaultValue = title;
                SqlDataSource1.InsertParameters["RELEASE_DATE"].DefaultValue = releaseDate;
                SqlDataSource1.InsertParameters["DURATION"].DefaultValue = duration;
                SqlDataSource1.InsertParameters["GENRE"].DefaultValue = genre;
                SqlDataSource1.Insert();

                ClearFields();
                FormHelper.ShowSuccess(lblMessage, "Movie record inserted successfully.");
            }
            catch (Exception)
            {
                FormHelper.ShowError(lblMessage, "Could not save the movie record. Check the movie ID and values, then try again.");
            }
        }

        protected void btnCancel_Click(object sender, EventArgs e)
        {
            ClearFields();
            FormHelper.Clear(lblMessage);
        }

        private bool TryGetFormValues(out string movieId, out string title, out string releaseDate, out string duration, out string genre)
        {
            string errorMessage;

            if (!FormHelper.TryGetRequiredNumber(txtMovieId.Text, "Movie ID", out movieId, out errorMessage))
            {
                return ShowValidationError(errorMessage, out title, out releaseDate, out duration, out genre);
            }

            if (!FormHelper.TryGetRequiredText(txtTitle.Text, "Title", out title, out errorMessage))
            {
                return ShowValidationError(errorMessage, out releaseDate, out duration, out genre);
            }

            if (!FormHelper.TryGetRequiredDate(txtReleaseDate.Text, "Release date", out releaseDate, out errorMessage))
            {
                return ShowValidationError(errorMessage, out duration, out genre);
            }

            if (!FormHelper.TryGetRequiredText(txtDuration.Text, "Duration", out duration, out errorMessage))
            {
                return ShowValidationError(errorMessage, out genre);
            }

            if (!FormHelper.TryGetRequiredText(txtGenre.Text, "Genre", out genre, out errorMessage))
            {
                FormHelper.ShowError(lblMessage, errorMessage);
                return false;
            }

            return true;
        }

        private bool ShowValidationError(string message, out string firstValue, out string secondValue, out string thirdValue, out string fourthValue)
        {
            firstValue = string.Empty;
            secondValue = string.Empty;
            thirdValue = string.Empty;
            fourthValue = string.Empty;
            FormHelper.ShowError(lblMessage, message);
            return false;
        }

        private bool ShowValidationError(string message, out string firstValue, out string secondValue, out string thirdValue)
        {
            firstValue = string.Empty;
            secondValue = string.Empty;
            thirdValue = string.Empty;
            FormHelper.ShowError(lblMessage, message);
            return false;
        }

        private bool ShowValidationError(string message, out string firstValue, out string secondValue)
        {
            firstValue = string.Empty;
            secondValue = string.Empty;
            FormHelper.ShowError(lblMessage, message);
            return false;
        }

        private bool ShowValidationError(string message, out string firstValue)
        {
            firstValue = string.Empty;
            FormHelper.ShowError(lblMessage, message);
            return false;
        }

        private void ClearFields()
        {
            txtMovieId.Text = string.Empty;
            txtTitle.Text = string.Empty;
            txtReleaseDate.Text = string.Empty;
            txtDuration.Text = string.Empty;
            txtGenre.Text = string.Empty;
        }

        protected void SqlDataSource1_Deleted(object sender, SqlDataSourceStatusEventArgs e)
        {
            if (e.Exception != null)
            {
                string msg = e.Exception.Message.Contains("ORA-02292")
                    ? "Cannot delete this movie: it has scheduled showtimes. Remove the showtimes first."
                    : "Delete failed. Please try again.";
                FormHelper.ShowError(lblMessage, msg);
                e.ExceptionHandled = true;
            }
        }
    }
}
