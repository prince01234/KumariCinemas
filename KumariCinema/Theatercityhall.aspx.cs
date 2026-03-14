using System;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace KumariCinema
{
    public partial class Theatercityhall : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnTheaterInsert_Click(object sender, EventArgs e)
        {
            string theaterId;
            string theaterName;
            string location;
            string contactInfo;

            if (!TryGetTheaterValues(out theaterId, out theaterName, out location, out contactInfo))
            {
                return;
            }

            try
            {
                SqlDataSourceTheater.InsertParameters["THEATER_ID"].DefaultValue = theaterId;
                SqlDataSourceTheater.InsertParameters["NAME"].DefaultValue = theaterName;
                SqlDataSourceTheater.InsertParameters["LOCATION"].DefaultValue = location;
                SqlDataSourceTheater.InsertParameters["CONTACT_INFO"].DefaultValue = contactInfo;
                SqlDataSourceTheater.Insert();

                ClearTheaterFields();
                FormHelper.ShowSuccess(lblTheaterMessage, "Theater record inserted successfully.");
            }
            catch (Exception)
            {
                FormHelper.ShowError(lblTheaterMessage, "Could not save the theater record. Check the values and try again.");
            }
        }

        protected void btnTheaterCancel_Click(object sender, EventArgs e)
        {
            ClearTheaterFields();
            FormHelper.Clear(lblTheaterMessage);
        }

        protected void btnHallInsert_Click(object sender, EventArgs e)
        {
            string hallId;
            string theaterId;
            string hallNumber;
            string capacity;

            if (!TryGetHallValues(out hallId, out theaterId, out hallNumber, out capacity))
            {
                return;
            }

            try
            {
                SqlDataSourceHall.InsertParameters["HALL_ID"].DefaultValue = hallId;
                SqlDataSourceHall.InsertParameters["THEATER_ID"].DefaultValue = theaterId;
                SqlDataSourceHall.InsertParameters["HALL_NUMBER"].DefaultValue = hallNumber;
                SqlDataSourceHall.InsertParameters["CAPACITY"].DefaultValue = capacity;
                SqlDataSourceHall.Insert();

                ClearHallFields();
                FormHelper.ShowSuccess(lblHallMessage, "Hall record inserted successfully.");
            }
            catch (Exception)
            {
                FormHelper.ShowError(lblHallMessage, "Could not save the hall record. Make sure the theater ID exists and the values are valid.");
            }
        }

        protected void btnHallCancel_Click(object sender, EventArgs e)
        {
            ClearHallFields();
            FormHelper.Clear(lblHallMessage);
        }

        protected void SqlDataSourceTheater_Deleted(object sender, SqlDataSourceStatusEventArgs e)
        {
            if (e.Exception != null)
            {
                string msg = e.Exception.Message.Contains("ORA-02292")
                    ? "Cannot delete this theater: it still has halls assigned. Remove the halls first."
                    : "Delete failed. Please try again.";
                FormHelper.ShowError(lblTheaterMessage, msg);
                e.ExceptionHandled = true;
            }
        }

        protected void SqlDataSourceHall_Deleted(object sender, SqlDataSourceStatusEventArgs e)
        {
            if (e.Exception != null)
            {
                string msg = e.Exception.Message.Contains("ORA-02292")
                    ? "Cannot delete this hall: it has scheduled showtimes. Remove the showtimes first."
                    : "Delete failed. Please try again.";
                FormHelper.ShowError(lblHallMessage, msg);
                e.ExceptionHandled = true;
            }
        }

        private bool TryGetTheaterValues(out string theaterId, out string theaterName, out string location, out string contactInfo)
        {
            string errorMessage;

            if (!FormHelper.TryGetRequiredNumber(txtTheaterId.Text, "Theater ID", out theaterId, out errorMessage))
            {
                return ShowValidationError(lblTheaterMessage, errorMessage, out theaterName, out location, out contactInfo);
            }

            if (!FormHelper.TryGetRequiredText(txtTheaterName.Text, "Theater name", out theaterName, out errorMessage))
            {
                return ShowValidationError(lblTheaterMessage, errorMessage, out location, out contactInfo);
            }

            if (!FormHelper.TryGetRequiredText(txtLocation.Text, "Location", out location, out errorMessage))
            {
                return ShowValidationError(lblTheaterMessage, errorMessage, out contactInfo);
            }

            if (!FormHelper.TryGetRequiredText(txtContactInfo.Text, "Contact information", out contactInfo, out errorMessage))
            {
                FormHelper.ShowError(lblTheaterMessage, errorMessage);
                return false;
            }

            return true;
        }

        private bool TryGetHallValues(out string hallId, out string theaterId, out string hallNumber, out string capacity)
        {
            string errorMessage;

            if (!FormHelper.TryGetRequiredNumber(txtHallId.Text, "Hall ID", out hallId, out errorMessage))
            {
                return ShowValidationError(lblHallMessage, errorMessage, out theaterId, out hallNumber, out capacity);
            }

            if (!FormHelper.TryGetRequiredNumber(txtHallTheaterId.Text, "Theater ID", out theaterId, out errorMessage))
            {
                return ShowValidationError(lblHallMessage, errorMessage, out hallNumber, out capacity);
            }

            if (!FormHelper.TryGetRequiredText(txtHallNumber.Text, "Hall number", out hallNumber, out errorMessage))
            {
                return ShowValidationError(lblHallMessage, errorMessage, out capacity);
            }

            if (!FormHelper.TryGetRequiredNumber(txtCapacity.Text, "Capacity", out capacity, out errorMessage))
            {
                FormHelper.ShowError(lblHallMessage, errorMessage);
                return false;
            }

            return true;
        }

        private bool ShowValidationError(System.Web.UI.WebControls.Label label, string message, out string firstValue, out string secondValue, out string thirdValue)
        {
            firstValue = string.Empty;
            secondValue = string.Empty;
            thirdValue = string.Empty;
            FormHelper.ShowError(label, message);
            return false;
        }

        private bool ShowValidationError(System.Web.UI.WebControls.Label label, string message, out string firstValue, out string secondValue)
        {
            firstValue = string.Empty;
            secondValue = string.Empty;
            FormHelper.ShowError(label, message);
            return false;
        }

        private bool ShowValidationError(System.Web.UI.WebControls.Label label, string message, out string firstValue)
        {
            firstValue = string.Empty;
            FormHelper.ShowError(label, message);
            return false;
        }

        private void ClearTheaterFields()
        {
            txtTheaterId.Text = string.Empty;
            txtTheaterName.Text = string.Empty;
            txtLocation.Text = string.Empty;
            txtContactInfo.Text = string.Empty;
        }

        private void ClearHallFields()
        {
            txtHallId.Text = string.Empty;
            txtHallTheaterId.Text = string.Empty;
            txtHallNumber.Text = string.Empty;
            txtCapacity.Text = string.Empty;
        }
    }
}
