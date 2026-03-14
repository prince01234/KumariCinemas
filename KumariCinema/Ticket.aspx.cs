using System;
using System.Configuration;
using System.Data.Common;
using System.Globalization;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace KumariCinema
{
    public partial class Ticket : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                txtBookingDate.Text = DateTime.Today.ToString("yyyy-MM-dd", CultureInfo.InvariantCulture);
                txtCancellationTime.Text = DateTime.Now.ToString("yyyy-MM-ddTHH:mm", CultureInfo.InvariantCulture);
            }
        }

        protected void btnInsert_Click(object sender, EventArgs e)
        {
            decimal userId;
            decimal showId;
            decimal seatId;
            decimal calculatedPrice;
            DateTime bookingDate;
            string paymentMethod;
            string bookingStatus;

            if (!TryGetFormValues(out userId, out showId, out seatId, out calculatedPrice, out bookingDate, out paymentMethod, out bookingStatus))
            {
                return;
            }

            try
            {
                decimal bookingId;
                decimal ticketId;
                decimal paymentId;

                using (var connection = CreateOpenConnection())
                using (var transaction = connection.BeginTransaction())
                {
                    EnsureSeatIsAvailable(connection, transaction, showId, seatId);

                    bookingId = GetNextId(connection, transaction, "BOOKING", "BOOKING_ID");
                    ticketId = GetNextId(connection, transaction, "TICKET", "TICKET_ID");
                    paymentId = GetNextId(connection, transaction, "PAYMENT", "PAYMENT_ID");

                    InsertBooking(connection, transaction, bookingId, userId, showId, bookingDate, bookingStatus, calculatedPrice);
                    InsertTicket(connection, transaction, ticketId, bookingId, seatId, calculatedPrice);
                    InsertPayment(connection, transaction, paymentId, bookingId, calculatedPrice, paymentMethod, DateTime.Now);

                    transaction.Commit();
                }

                ClearFields();
                GridView1.DataBind();
                GridViewPayment.DataBind();
                FormHelper.ShowSuccess(lblMessage, string.Format("Saved successfully. Booking ID: {0}, Ticket ID: {1}, Payment ID: {2}.", bookingId, ticketId, paymentId));
            }
            catch (InvalidOperationException ex)
            {
                FormHelper.ShowError(lblMessage, ex.Message);
            }
            catch (Exception)
            {
                FormHelper.ShowError(lblMessage, "Could not save booking/ticket/payment. Check related values and try again.");
            }
        }

        protected void btnCancel_Click(object sender, EventArgs e)
        {
            ClearFields();
            FormHelper.Clear(lblMessage);
        }

        protected void btnCancellationInsert_Click(object sender, EventArgs e)
        {
            decimal ticketId;
            decimal refundAmount;
            DateTime cancellationTime;
            string cancellationReason;

            if (!TryGetCancellationValues(out ticketId, out cancellationTime, out cancellationReason, out refundAmount))
            {
                return;
            }

            try
            {
                decimal cancellationId;
                using (var connection = CreateOpenConnection())
                using (var transaction = connection.BeginTransaction())
                {
                    cancellationId = GetNextId(connection, transaction, "CANCELLATION", "CANCELLATION_ID");
                    InsertCancellation(connection, transaction, cancellationId, ticketId, cancellationTime, cancellationReason, refundAmount);
                    UpdateBookingStatusToCancelled(connection, transaction, ticketId);
                    transaction.Commit();
                }

                ClearCancellationFields();
                GridViewCancellation.DataBind();
                FormHelper.ShowSuccess(lblCancellationMessage, "Cancellation inserted successfully. ID: " + cancellationId + ".");
            }
            catch (InvalidOperationException ex)
            {
                FormHelper.ShowError(lblCancellationMessage, ex.Message);
            }
            catch (Exception)
            {
                FormHelper.ShowError(lblCancellationMessage, "Could not save cancellation. Check ticket and values, then try again.");
            }
        }

        protected void btnCancellationCancel_Click(object sender, EventArgs e)
        {
            ClearCancellationFields();
            FormHelper.Clear(lblCancellationMessage);
        }

        private bool TryGetFormValues(out decimal userId, out decimal showId, out decimal seatId, out decimal calculatedPrice, out DateTime bookingDate, out string paymentMethod, out string bookingStatus)
        {
            userId = 0;
            showId = 0;
            seatId = 0;
            calculatedPrice = 0;
            bookingDate = DateTime.MinValue;
            paymentMethod = string.Empty;
            bookingStatus = string.Empty;

            string normalized;
            string errorMessage;

            if (!FormHelper.TryGetRequiredNumber(ddlUserId.SelectedValue, "User", out normalized, out errorMessage) ||
                !decimal.TryParse(normalized, NumberStyles.Number, CultureInfo.InvariantCulture, out userId))
            {
                FormHelper.ShowError(lblMessage, string.IsNullOrEmpty(errorMessage) ? "User is required." : errorMessage);
                return false;
            }

            if (!FormHelper.TryGetRequiredNumber(ddlShowId.SelectedValue, "Showtime", out normalized, out errorMessage) ||
                !decimal.TryParse(normalized, NumberStyles.Number, CultureInfo.InvariantCulture, out showId))
            {
                FormHelper.ShowError(lblMessage, string.IsNullOrEmpty(errorMessage) ? "Showtime is required." : errorMessage);
                return false;
            }

            if (!FormHelper.TryGetRequiredNumber(ddlSeatId.SelectedValue, "Seat", out normalized, out errorMessage) ||
                !decimal.TryParse(normalized, NumberStyles.Number, CultureInfo.InvariantCulture, out seatId))
            {
                FormHelper.ShowError(lblMessage, string.IsNullOrEmpty(errorMessage) ? "Seat is required." : errorMessage);
                return false;
            }

            if (!FormHelper.TryGetRequiredNumber(txtCalculatedPrice.Text, "Calculated price", out normalized, out errorMessage) ||
                !decimal.TryParse(normalized, NumberStyles.Number, CultureInfo.InvariantCulture, out calculatedPrice))
            {
                FormHelper.ShowError(lblMessage, string.IsNullOrEmpty(errorMessage) ? "Calculated price is required." : errorMessage);
                return false;
            }

            if (!FormHelper.TryGetRequiredDate(txtBookingDate.Text, "Booking date", out normalized, out errorMessage) ||
                !DateTime.TryParseExact(normalized, "yyyy-MM-dd", CultureInfo.InvariantCulture, DateTimeStyles.None, out bookingDate))
            {
                FormHelper.ShowError(lblMessage, string.IsNullOrEmpty(errorMessage) ? "Booking date is required." : errorMessage);
                return false;
            }

            if (!FormHelper.TryGetRequiredText(ddlPaymentMethod.SelectedValue, "Payment method", out paymentMethod, out errorMessage))
            {
                FormHelper.ShowError(lblMessage, errorMessage);
                return false;
            }

            if (!FormHelper.TryGetRequiredText(ddlBookingStatus.SelectedValue, "Booking status", out bookingStatus, out errorMessage))
            {
                FormHelper.ShowError(lblMessage, errorMessage);
                return false;
            }

            return true;
        }

        private bool TryGetCancellationValues(out decimal ticketId, out DateTime cancellationTime, out string cancellationReason, out decimal refundAmount)
        {
            ticketId = 0;
            cancellationTime = DateTime.MinValue;
            cancellationReason = string.Empty;
            refundAmount = 0;

            string normalized;
            string errorMessage;

            if (!FormHelper.TryGetRequiredNumber(txtCancelTicketId.Text, "Ticket ID", out normalized, out errorMessage) ||
                !decimal.TryParse(normalized, NumberStyles.Number, CultureInfo.InvariantCulture, out ticketId))
            {
                FormHelper.ShowError(lblCancellationMessage, string.IsNullOrEmpty(errorMessage) ? "Ticket ID is required." : errorMessage);
                return false;
            }

            if (!FormHelper.TryGetRequiredDateTime(txtCancellationTime.Text, "Cancellation time", out normalized, out errorMessage) ||
                !DateTime.TryParseExact(normalized, "yyyy-MM-dd HH:mm:ss", CultureInfo.InvariantCulture, DateTimeStyles.None, out cancellationTime))
            {
                FormHelper.ShowError(lblCancellationMessage, string.IsNullOrEmpty(errorMessage) ? "Cancellation time is required." : errorMessage);
                return false;
            }

            if (!FormHelper.TryGetRequiredText(txtCancellationReason.Text, "Cancellation reason", out cancellationReason, out errorMessage))
            {
                FormHelper.ShowError(lblCancellationMessage, errorMessage);
                return false;
            }

            if (!FormHelper.TryGetRequiredNumber(txtRefundAmount.Text, "Refund amount", out normalized, out errorMessage) ||
                !decimal.TryParse(normalized, NumberStyles.Number, CultureInfo.InvariantCulture, out refundAmount))
            {
                FormHelper.ShowError(lblCancellationMessage, string.IsNullOrEmpty(errorMessage) ? "Refund amount is required." : errorMessage);
                return false;
            }

            return true;
        }

        private DbConnection CreateOpenConnection()
        {
            var connectionSettings = ConfigurationManager.ConnectionStrings["ConnectionString"];
            var factory = DbProviderFactories.GetFactory(connectionSettings.ProviderName);
            var connection = factory.CreateConnection();
            connection.ConnectionString = connectionSettings.ConnectionString;
            connection.Open();
            return connection;
        }

        private decimal GetNextId(DbConnection connection, DbTransaction transaction, string tableName, string columnName)
        {
            using (var command = connection.CreateCommand())
            {
                command.Transaction = transaction;
                command.CommandText = string.Format("SELECT NVL(MAX(\"{0}\"), 0) + 1 FROM \"{1}\"", columnName, tableName);
                object result = command.ExecuteScalar();
                return result == null || result == DBNull.Value ? 1 : Convert.ToDecimal(result);
            }
        }

        private void EnsureSeatIsAvailable(DbConnection connection, DbTransaction transaction, decimal showId, decimal seatId)
        {
            using (var command = connection.CreateCommand())
            {
                command.Transaction = transaction;
                command.CommandText = "SELECT COUNT(*) FROM \"BOOKING\" b JOIN \"TICKET\" t ON t.\"BOOKING_ID\" = b.\"BOOKING_ID\" WHERE b.\"SHOW_ID\" = :P_SHOW_ID AND t.\"SEAT_ID\" = :P_SEAT_ID AND UPPER(NVL(b.\"STATUS\", 'CONFIRMED')) <> 'CANCELLED'";

                AddParameter(command, "P_SHOW_ID", showId);
                AddParameter(command, "P_SEAT_ID", seatId);

                object result = command.ExecuteScalar();
                decimal bookedCount = result == null || result == DBNull.Value ? 0 : Convert.ToDecimal(result);
                if (bookedCount > 0)
                {
                    throw new InvalidOperationException("This seat is already booked for the selected showtime.");
                }
            }
        }

        private void InsertBooking(DbConnection connection, DbTransaction transaction, decimal bookingId, decimal userId, decimal showId, DateTime bookingDate, string status, decimal totalAmount)
        {
            using (var command = connection.CreateCommand())
            {
                command.Transaction = transaction;
                command.CommandText = "INSERT INTO \"BOOKING\" (\"BOOKING_ID\", \"USER_ID\", \"SHOW_ID\", \"BOOKING_DATE\", \"STATUS\", \"TOTAL_AMOUNT\") VALUES (:P_BOOKING_ID, :P_USER_ID, :P_SHOW_ID, :P_BOOKING_DATE, :P_STATUS, :P_TOTAL_AMOUNT)";

                AddParameter(command, "P_BOOKING_ID", bookingId);
                AddParameter(command, "P_USER_ID", userId);
                AddParameter(command, "P_SHOW_ID", showId);
                AddParameter(command, "P_BOOKING_DATE", bookingDate);
                AddParameter(command, "P_STATUS", status);
                AddParameter(command, "P_TOTAL_AMOUNT", totalAmount);

                command.ExecuteNonQuery();
            }
        }

        private void InsertTicket(DbConnection connection, DbTransaction transaction, decimal ticketId, decimal bookingId, decimal seatId, decimal calculatedPrice)
        {
            using (var command = connection.CreateCommand())
            {
                command.Transaction = transaction;
                command.CommandText = "INSERT INTO \"TICKET\" (\"TICKET_ID\", \"BOOKING_ID\", \"SEAT_ID\", \"CALCULATED_PRICE\") VALUES (:P_TICKET_ID, :P_BOOKING_ID, :P_SEAT_ID, :P_CALCULATED_PRICE)";

                AddParameter(command, "P_TICKET_ID", ticketId);
                AddParameter(command, "P_BOOKING_ID", bookingId);
                AddParameter(command, "P_SEAT_ID", seatId);
                AddParameter(command, "P_CALCULATED_PRICE", calculatedPrice);

                command.ExecuteNonQuery();
            }
        }

        private void InsertPayment(DbConnection connection, DbTransaction transaction, decimal paymentId, decimal bookingId, decimal amount, string method, DateTime paymentDate)
        {
            using (var command = connection.CreateCommand())
            {
                command.Transaction = transaction;
                command.CommandText = "INSERT INTO \"PAYMENT\" (\"PAYMENT_ID\", \"BOOKING_ID\", \"AMOUNT\", \"METHOD\", \"PAYMENT_DATE\") VALUES (:P_PAYMENT_ID, :P_BOOKING_ID, :P_AMOUNT, :P_METHOD, :P_PAYMENT_DATE)";

                AddParameter(command, "P_PAYMENT_ID", paymentId);
                AddParameter(command, "P_BOOKING_ID", bookingId);
                AddParameter(command, "P_AMOUNT", amount);
                AddParameter(command, "P_METHOD", method);
                AddParameter(command, "P_PAYMENT_DATE", paymentDate);

                command.ExecuteNonQuery();
            }
        }

        private void InsertCancellation(DbConnection connection, DbTransaction transaction, decimal cancellationId, decimal ticketId, DateTime cancellationTime, string reason, decimal refundAmount)
        {
            using (var command = connection.CreateCommand())
            {
                command.Transaction = transaction;
                command.CommandText = "INSERT INTO \"CANCELLATION\" (\"CANCELLATION_ID\", \"TICKET_ID\", \"CANCELLATION_TIME\", \"CANCELLATION_REASON\", \"REFUND_AMOUNT\") VALUES (:P_CANCELLATION_ID, :P_TICKET_ID, :P_CANCELLATION_TIME, :P_CANCELLATION_REASON, :P_REFUND_AMOUNT)";

                AddParameter(command, "P_CANCELLATION_ID", cancellationId);
                AddParameter(command, "P_TICKET_ID", ticketId);
                AddParameter(command, "P_CANCELLATION_TIME", cancellationTime);
                AddParameter(command, "P_CANCELLATION_REASON", reason);
                AddParameter(command, "P_REFUND_AMOUNT", refundAmount);

                command.ExecuteNonQuery();
            }
        }

        private void UpdateBookingStatusToCancelled(DbConnection connection, DbTransaction transaction, decimal ticketId)
        {
            using (var command = connection.CreateCommand())
            {
                command.Transaction = transaction;
                command.CommandText = "UPDATE \"BOOKING\" SET \"STATUS\" = 'Cancelled' WHERE \"BOOKING_ID\" = (SELECT \"BOOKING_ID\" FROM \"TICKET\" WHERE \"TICKET_ID\" = :P_TICKET_ID)";
                AddParameter(command, "P_TICKET_ID", ticketId);

                int affectedRows = command.ExecuteNonQuery();
                if (affectedRows <= 0)
                {
                    throw new InvalidOperationException("No booking found for the selected ticket ID.");
                }
            }
        }

        private void AddParameter(DbCommand command, string name, object value)
        {
            var parameter = command.CreateParameter();
            parameter.ParameterName = name;
            parameter.Value = value ?? DBNull.Value;
            command.Parameters.Add(parameter);
        }

        private void ClearFields()
        {
            ddlUserId.SelectedIndex = 0;
            ddlShowId.SelectedIndex = 0;
            ddlSeatId.SelectedIndex = 0;
            txtCalculatedPrice.Text = string.Empty;
            ddlPaymentMethod.SelectedIndex = 0;
            ddlBookingStatus.SelectedIndex = 0;
            txtBookingDate.Text = DateTime.Today.ToString("yyyy-MM-dd", CultureInfo.InvariantCulture);
        }

        private void ClearCancellationFields()
        {
            txtCancelTicketId.Text = string.Empty;
            txtCancellationReason.Text = string.Empty;
            txtRefundAmount.Text = string.Empty;
            txtCancellationTime.Text = DateTime.Now.ToString("yyyy-MM-ddTHH:mm", CultureInfo.InvariantCulture);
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

        protected void SqlDataSourcePayment_Updated(object sender, SqlDataSourceStatusEventArgs e)
        {
            if (e.Exception != null)
            {
                FormHelper.ShowError(lblMessage, "Payment update failed. Check the values and try again.");
                e.ExceptionHandled = true;
                return;
            }

            FormHelper.ShowSuccess(lblMessage, "Payment updated successfully.");
        }

        protected void SqlDataSourcePayment_Deleted(object sender, SqlDataSourceStatusEventArgs e)
        {
            if (e.Exception != null)
            {
                FormHelper.ShowError(lblMessage, "Payment delete failed. It may be linked to another record.");
                e.ExceptionHandled = true;
            }
        }

        protected void SqlDataSourceCancellation_Deleted(object sender, SqlDataSourceStatusEventArgs e)
        {
            if (e.Exception != null)
            {
                FormHelper.ShowError(lblCancellationMessage, "Cancellation delete failed. Please try again.");
                e.ExceptionHandled = true;
            }
        }
    }
}
