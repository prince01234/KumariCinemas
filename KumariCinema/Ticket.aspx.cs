using System;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace KumariCinema
{
    public partial class Ticket : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnInsert_Click(object sender, EventArgs e)
        {
            string ticketId;
            string bookingId;
            string seatId;
            string calculatedPrice;

            if (!TryGetFormValues(out ticketId, out bookingId, out seatId, out calculatedPrice))
            {
                return;
            }

            try
            {
                SqlDataSource1.InsertParameters["TICKET_ID"].DefaultValue = ticketId;
                SqlDataSource1.InsertParameters["BOOKING_ID"].DefaultValue = bookingId;
                SqlDataSource1.InsertParameters["SEAT_ID"].DefaultValue = seatId;
                SqlDataSource1.InsertParameters["CALCULATED_PRICE"].DefaultValue = calculatedPrice;
                SqlDataSource1.Insert();

                ClearFields();
                FormHelper.ShowSuccess(lblMessage, "Ticket record inserted successfully.");
            }
            catch (Exception)
            {
                FormHelper.ShowError(lblMessage, "Could not save the ticket record. Check related IDs and values, then try again.");
            }
        }

        protected void btnCancel_Click(object sender, EventArgs e)
        {
            ClearFields();
            FormHelper.Clear(lblMessage);
        }

        private bool TryGetFormValues(out string ticketId, out string bookingId, out string seatId, out string calculatedPrice)
        {
            string errorMessage;

            if (!FormHelper.TryGetRequiredNumber(txtTicketId.Text, "Ticket ID", out ticketId, out errorMessage))
            {
                return ShowValidationError(errorMessage, out bookingId, out seatId, out calculatedPrice);
            }

            if (!FormHelper.TryGetRequiredNumber(txtBookingId.Text, "Booking ID", out bookingId, out errorMessage))
            {
                return ShowValidationError(errorMessage, out seatId, out calculatedPrice);
            }

            if (!FormHelper.TryGetRequiredNumber(txtSeatId.Text, "Seat ID", out seatId, out errorMessage))
            {
                return ShowValidationError(errorMessage, out calculatedPrice);
            }

            if (!FormHelper.TryGetRequiredNumber(txtCalculatedPrice.Text, "Calculated price", out calculatedPrice, out errorMessage))
            {
                FormHelper.ShowError(lblMessage, errorMessage);
                return false;
            }

            return true;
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
            txtTicketId.Text = string.Empty;
            txtBookingId.Text = string.Empty;
            txtSeatId.Text = string.Empty;
            txtCalculatedPrice.Text = string.Empty;
        }

        protected void SqlDataSource1_Deleted(object sender, SqlDataSourceStatusEventArgs e)
        {
            if (e.Exception != null)
            {
                string msg = e.Exception.Message.Contains("ORA-02292")
                    ? "Cannot delete this ticket: it is referenced by other records."
                    : "Delete failed. Please try again.";
                FormHelper.ShowError(lblMessage, msg);
                e.ExceptionHandled = true;
            }
        }
    }
}
