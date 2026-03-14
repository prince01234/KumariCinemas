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

        protected void btnSeatInsert_Click(object sender, EventArgs e)
        {
            string seatId;
            string hallId;
            string seatRow;
            string seatNumber;
            string seatType;

            if (!TryGetSeatValues(out seatId, out hallId, out seatRow, out seatNumber, out seatType))
            {
                return;
            }

            try
            {
                SqlDataSourceSeat.InsertParameters["SEAT_ID"].DefaultValue = seatId;
                SqlDataSourceSeat.InsertParameters["HALL_ID"].DefaultValue = hallId;
                SqlDataSourceSeat.InsertParameters["SEAT_ROW"].DefaultValue = seatRow;
                SqlDataSourceSeat.InsertParameters["SEAT_NUMBER"].DefaultValue = seatNumber;
                SqlDataSourceSeat.InsertParameters["SEAT_TYPE"].DefaultValue = seatType;
                SqlDataSourceSeat.Insert();

                ClearSeatFields();
                FormHelper.ShowSuccess(lblSeatMessage, "Seat record inserted successfully.");
            }
            catch (Exception)
            {
                FormHelper.ShowError(lblSeatMessage, "Could not save the seat record. Check hall and seat values, then try again.");
            }
        }

        protected void btnSeatCancel_Click(object sender, EventArgs e)
        {
            ClearSeatFields();
            FormHelper.Clear(lblSeatMessage);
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
                    ? "Cannot delete this hall: it has related records (showtimes or seats). Remove them first."
                    : "Delete failed. Please try again.";
                FormHelper.ShowError(lblHallMessage, msg);
                e.ExceptionHandled = true;
            }
        }

        protected void SqlDataSourceSeat_Deleted(object sender, SqlDataSourceStatusEventArgs e)
        {
            if (e.Exception != null)
            {
                string msg = e.Exception.Message.Contains("ORA-02292")
                    ? "Cannot delete this seat: it is used by tickets."
                    : "Delete failed. Please try again.";
                FormHelper.ShowError(lblSeatMessage, msg);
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

        private bool TryGetSeatValues(out string seatId, out string hallId, out string seatRow, out string seatNumber, out string seatType)
        {
            string errorMessage;

            if (!FormHelper.TryGetRequiredNumber(txtSeatId.Text, "Seat ID", out seatId, out errorMessage))
            {
                return ShowValidationError(lblSeatMessage, errorMessage, out hallId, out seatRow, out seatNumber, out seatType);
            }

            if (!FormHelper.TryGetRequiredNumber(txtSeatHallId.Text, "Hall ID", out hallId, out errorMessage))
            {
                return ShowValidationError(lblSeatMessage, errorMessage, out seatRow, out seatNumber, out seatType);
            }

            if (!FormHelper.TryGetRequiredText(txtSeatRow.Text, "Seat row", out seatRow, out errorMessage))
            {
                return ShowValidationError(lblSeatMessage, errorMessage, out seatNumber, out seatType);
            }

            if (!FormHelper.TryGetRequiredNumber(txtSeatNumber.Text, "Seat number", out seatNumber, out errorMessage))
            {
                return ShowValidationError(lblSeatMessage, errorMessage, out seatType);
            }

            if (!FormHelper.TryGetRequiredText(txtSeatType.Text, "Seat type", out seatType, out errorMessage))
            {
                FormHelper.ShowError(lblSeatMessage, errorMessage);
                return false;
            }

            return true;
        }

        private bool ShowValidationError(System.Web.UI.WebControls.Label label, string message, out string firstValue, out string secondValue, out string thirdValue, out string fourthValue)
        {
            firstValue = string.Empty;
            secondValue = string.Empty;
            thirdValue = string.Empty;
            fourthValue = string.Empty;
            FormHelper.ShowError(label, message);
            return false;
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

        private void ClearSeatFields()
        {
            txtSeatId.Text = string.Empty;
            txtSeatHallId.Text = string.Empty;
            txtSeatRow.Text = string.Empty;
            txtSeatNumber.Text = string.Empty;
            txtSeatType.Text = string.Empty;
        }
    }
}
