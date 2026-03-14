using System;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace KumariCinema
{
    public partial class Showtimes : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnInsert_Click(object sender, EventArgs e)
        {
            string showId;
            string movieId;
            string hallId;
            string ruleId;
            string startTime;
            string basePrice;

            if (!TryGetFormValues(out showId, out movieId, out hallId, out ruleId, out startTime, out basePrice))
            {
                return;
            }

            try
            {
                SqlDataSource1.InsertParameters["SHOW_ID"].DefaultValue = showId;
                SqlDataSource1.InsertParameters["MOVIE_ID"].DefaultValue = movieId;
                SqlDataSource1.InsertParameters["HALL_ID"].DefaultValue = hallId;
                SqlDataSource1.InsertParameters["RULE_ID"].DefaultValue = ruleId;
                SqlDataSource1.InsertParameters["START_TIME"].DefaultValue = startTime;
                SqlDataSource1.InsertParameters["BASE_PRICE"].DefaultValue = basePrice;
                SqlDataSource1.Insert();

                ClearFields();
                FormHelper.ShowSuccess(lblMessage, "Showtime record inserted successfully.");
            }
            catch (Exception)
            {
                FormHelper.ShowError(lblMessage, "Could not save the showtime record. Check related IDs and date values, then try again.");
            }
        }

        protected void btnCancel_Click(object sender, EventArgs e)
        {
            ClearFields();
            FormHelper.Clear(lblMessage);
        }

        protected void btnRuleInsert_Click(object sender, EventArgs e)
        {
            string ruleId;
            string ruleName;
            string ruleAmount;
            string errorMessage;

            if (!FormHelper.TryGetRequiredNumber(txtPricingRuleId.Text, "Rule ID", out ruleId, out errorMessage))
            {
                FormHelper.ShowError(lblRuleMessage, errorMessage);
                return;
            }

            if (!FormHelper.TryGetRequiredText(txtPricingRuleName.Text, "Rule name", out ruleName, out errorMessage))
            {
                FormHelper.ShowError(lblRuleMessage, errorMessage);
                return;
            }

            if (!FormHelper.TryGetRequiredNumber(txtPricingRuleAmount.Text, "Rule amount", out ruleAmount, out errorMessage))
            {
                FormHelper.ShowError(lblRuleMessage, errorMessage);
                return;
            }

            try
            {
                SqlDataSourceRule.InsertParameters["RULE_ID"].DefaultValue = ruleId;
                SqlDataSourceRule.InsertParameters["RULE_NAME"].DefaultValue = ruleName;
                SqlDataSourceRule.InsertParameters["RULE_AMOUNT"].DefaultValue = ruleAmount;
                SqlDataSourceRule.Insert();

                ClearRuleFields();
                FormHelper.ShowSuccess(lblRuleMessage, "Pricing rule inserted successfully.");
            }
            catch (Exception)
            {
                FormHelper.ShowError(lblRuleMessage, "Could not save the pricing rule. Check values and try again.");
            }
        }

        protected void btnRuleCancel_Click(object sender, EventArgs e)
        {
            ClearRuleFields();
            FormHelper.Clear(lblRuleMessage);
        }

        private bool TryGetFormValues(out string showId, out string movieId, out string hallId, out string ruleId, out string startTime, out string basePrice)
        {
            string errorMessage;

            if (!FormHelper.TryGetRequiredNumber(txtShowId.Text, "Show ID", out showId, out errorMessage))
            {
                return ShowValidationError(errorMessage, out movieId, out hallId, out ruleId, out startTime, out basePrice);
            }

            if (!FormHelper.TryGetRequiredNumber(txtMovieId.Text, "Movie ID", out movieId, out errorMessage))
            {
                return ShowValidationError(errorMessage, out hallId, out ruleId, out startTime, out basePrice);
            }

            if (!FormHelper.TryGetRequiredNumber(txtHallId.Text, "Hall ID", out hallId, out errorMessage))
            {
                return ShowValidationError(errorMessage, out ruleId, out startTime, out basePrice);
            }

            if (!FormHelper.TryGetRequiredNumber(txtRuleId.Text, "Rule ID", out ruleId, out errorMessage))
            {
                return ShowValidationError(errorMessage, out startTime, out basePrice);
            }

            if (!FormHelper.TryGetRequiredDateTime(txtStartTime.Text, "Start time", out startTime, out errorMessage))
            {
                return ShowValidationError(errorMessage, out basePrice);
            }

            if (!FormHelper.TryGetRequiredNumber(txtBasePrice.Text, "Base price", out basePrice, out errorMessage))
            {
                FormHelper.ShowError(lblMessage, errorMessage);
                return false;
            }

            return true;
        }

        private bool ShowValidationError(string message, out string firstValue, out string secondValue, out string thirdValue, out string fourthValue, out string fifthValue)
        {
            firstValue = string.Empty;
            secondValue = string.Empty;
            thirdValue = string.Empty;
            fourthValue = string.Empty;
            fifthValue = string.Empty;
            FormHelper.ShowError(lblMessage, message);
            return false;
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
            txtShowId.Text = string.Empty;
            txtMovieId.Text = string.Empty;
            txtHallId.Text = string.Empty;
            txtRuleId.Text = string.Empty;
            txtStartTime.Text = string.Empty;
            txtBasePrice.Text = string.Empty;
        }

        private void ClearRuleFields()
        {
            txtPricingRuleId.Text = string.Empty;
            txtPricingRuleName.Text = string.Empty;
            txtPricingRuleAmount.Text = string.Empty;
        }

        protected void SqlDataSource1_Deleted(object sender, SqlDataSourceStatusEventArgs e)
        {
            if (e.Exception != null)
            {
                string msg = e.Exception.Message.Contains("ORA-02292")
                    ? "Cannot delete this showtime: it has related tickets. Remove the tickets first."
                    : "Delete failed. Please try again.";
                FormHelper.ShowError(lblMessage, msg);
                e.ExceptionHandled = true;
            }
        }

        protected void SqlDataSourceRule_Deleted(object sender, SqlDataSourceStatusEventArgs e)
        {
            if (e.Exception != null)
            {
                string msg = e.Exception.Message.Contains("ORA-02292")
                    ? "Cannot delete this pricing rule: it is used by showtimes."
                    : "Delete failed. Please try again.";
                FormHelper.ShowError(lblRuleMessage, msg);
                e.ExceptionHandled = true;
            }
        }
    }
}
