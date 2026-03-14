using System;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace KumariCinema
{
    public partial class User : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnInsert_Click(object sender, EventArgs e)
        {
            string userId;
            string fullName;
            string email;
            string phone;
            string passwordHash;

            if (!TryGetFormValues(out userId, out fullName, out email, out phone, out passwordHash))
            {
                return;
            }

            try
            {
                SqlDataSource1.InsertParameters["USER_ID"].DefaultValue = userId;
                SqlDataSource1.InsertParameters["FULL_NAME"].DefaultValue = fullName;
                SqlDataSource1.InsertParameters["EMAIL"].DefaultValue = email;
                SqlDataSource1.InsertParameters["PHONE"].DefaultValue = phone;
                SqlDataSource1.InsertParameters["PASSWORD_HASH"].DefaultValue = passwordHash;
                SqlDataSource1.Insert();

                ClearFields();
                GridView1.DataBind();
                FormHelper.ShowSuccess(lblMessage, "User record inserted successfully.");
            }
            catch (Exception)
            {
                FormHelper.ShowError(lblMessage, "Could not save the user record. Check for duplicate IDs or invalid data and try again.");
            }
        }

        protected void btnCancel_Click(object sender, EventArgs e)
        {
            ClearFields();
            FormHelper.Clear(lblMessage);
        }

        protected void GridView1_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            if (e.Row.RowType != DataControlRowType.DataRow)
            {
                return;
            }

            var deleteButton = e.Row.Cells[0].Controls.Count > 2 ? e.Row.Cells[0].Controls[2] as LinkButton : null;
            if (deleteButton != null && string.Equals(deleteButton.CommandName, "Delete", StringComparison.OrdinalIgnoreCase))
            {
                deleteButton.OnClientClick = "return showDeleteModal(this, false);";
            }

            var forceDeleteButton = e.Row.FindControl("btnForceDelete") as LinkButton;
            if (forceDeleteButton != null)
            {
                forceDeleteButton.OnClientClick = "return showDeleteModal(this, true);";
            }
        }

        protected void GridView1_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (!string.Equals(e.CommandName, "ForceDelete", StringComparison.OrdinalIgnoreCase))
            {
                return;
            }

            decimal userId;
            if (!decimal.TryParse(Convert.ToString(e.CommandArgument), out userId))
            {
                FormHelper.ShowError(lblMessage, "Invalid user ID for force delete.");
                return;
            }

            try
            {
                CascadeDeleteHelper.ExecuteCascade("USERS", "USER_ID", userId);
                GridView1.EditIndex = -1;
                GridView1.DataBind();
                FormHelper.ShowSuccess(lblMessage, "User and all related records deleted successfully.");
            }
            catch (Exception ex)
            {
                FormHelper.ShowError(lblMessage, "Force delete failed: " + ex.Message);
            }
        }

        private bool TryGetFormValues(out string userId, out string fullName, out string email, out string phone, out string passwordHash)
        {
            string errorMessage;

            if (!FormHelper.TryGetRequiredNumber(txtUserId.Text, "User ID", out userId, out errorMessage))
            {
                return ShowValidationError(errorMessage, out fullName, out email, out phone, out passwordHash);
            }

            if (!FormHelper.TryGetRequiredText(txtFullName.Text, "Full name", out fullName, out errorMessage))
            {
                return ShowValidationError(errorMessage, out email, out phone, out passwordHash);
            }

            if (!FormHelper.TryGetRequiredEmail(txtEmail.Text, "Email", out email, out errorMessage))
            {
                return ShowValidationError(errorMessage, out phone, out passwordHash);
            }

            if (!FormHelper.TryGetRequiredText(txtPhone.Text, "Phone", out phone, out errorMessage))
            {
                return ShowValidationError(errorMessage, out passwordHash);
            }

            if (!FormHelper.TryGetRequiredText(txtPasswordHash.Text, "Password value", out passwordHash, out errorMessage))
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
            txtUserId.Text = string.Empty;
            txtFullName.Text = string.Empty;
            txtEmail.Text = string.Empty;
            txtPhone.Text = string.Empty;
            txtPasswordHash.Text = string.Empty;
        }

        protected void SqlDataSource1_Deleted(object sender, SqlDataSourceStatusEventArgs e)
        {
            if (e.Exception != null)
            {
                string msg = e.Exception.Message.Contains("ORA-02292")
                    ? "Cannot delete this user: they have related records (e.g. bookings or tickets). Use force delete if you want to remove all related data."
                    : "Delete failed. Please try again.";
                FormHelper.ShowError(lblMessage, msg);
                e.ExceptionHandled = true;
            }
        }
    }
}