using System;
using System.Globalization;
using System.Net.Mail;
using System.Web.UI.WebControls;

namespace KumariCinema
{
    internal static class FormHelper
    {
        private static readonly string[] DateFormats =
        {
            "yyyy-MM-dd",
            "yyyy-MM-dd HH:mm",
            "yyyy-MM-dd HH:mm:ss",
            "yyyy-MM-ddTHH:mm",
            "yyyy-MM-ddTHH:mm:ss",
            "M/d/yyyy",
            "M/d/yyyy h:mm tt",
            "M/d/yyyy h:mm:ss tt",
            "dd/MM/yyyy",
            "dd/MM/yyyy HH:mm",
            "dd/MM/yyyy HH:mm:ss"
        };

        public static string Clean(string value)
        {
            return (value ?? string.Empty).Trim();
        }

        public static bool TryGetRequiredText(string value, string fieldName, out string cleanedValue, out string errorMessage)
        {
            cleanedValue = Clean(value);
            if (cleanedValue.Length == 0)
            {
                errorMessage = fieldName + " is required.";
                return false;
            }

            errorMessage = string.Empty;
            return true;
        }

        public static bool TryGetRequiredEmail(string value, string fieldName, out string cleanedValue, out string errorMessage)
        {
            if (!TryGetRequiredText(value, fieldName, out cleanedValue, out errorMessage))
            {
                return false;
            }

            try
            {
                MailAddress address = new MailAddress(cleanedValue);
                if (!string.Equals(address.Address, cleanedValue, StringComparison.OrdinalIgnoreCase))
                {
                    errorMessage = fieldName + " must be a valid email address.";
                    return false;
                }
            }
            catch (FormatException)
            {
                errorMessage = fieldName + " must be a valid email address.";
                return false;
            }

            errorMessage = string.Empty;
            return true;
        }

        public static bool TryGetRequiredNumber(string value, string fieldName, out string normalizedValue, out string errorMessage)
        {
            string cleanedValue;
            decimal parsedValue;

            if (!TryGetRequiredText(value, fieldName, out cleanedValue, out errorMessage))
            {
                normalizedValue = string.Empty;
                return false;
            }

            if (!decimal.TryParse(cleanedValue, NumberStyles.Number, CultureInfo.InvariantCulture, out parsedValue) &&
                !decimal.TryParse(cleanedValue, NumberStyles.Number, CultureInfo.CurrentCulture, out parsedValue))
            {
                normalizedValue = string.Empty;
                errorMessage = fieldName + " must be a valid number.";
                return false;
            }

            normalizedValue = parsedValue.ToString(CultureInfo.InvariantCulture);
            errorMessage = string.Empty;
            return true;
        }

        public static bool TryGetRequiredDate(string value, string fieldName, out string normalizedValue, out string errorMessage)
        {
            DateTime parsedValue;
            if (!TryGetRequiredDateTimeInternal(value, fieldName, out parsedValue, out errorMessage))
            {
                normalizedValue = string.Empty;
                return false;
            }

            normalizedValue = parsedValue.ToString("yyyy-MM-dd", CultureInfo.InvariantCulture);
            errorMessage = string.Empty;
            return true;
        }

        public static bool TryGetRequiredDateTime(string value, string fieldName, out string normalizedValue, out string errorMessage)
        {
            DateTime parsedValue;
            if (!TryGetRequiredDateTimeInternal(value, fieldName, out parsedValue, out errorMessage))
            {
                normalizedValue = string.Empty;
                return false;
            }

            normalizedValue = parsedValue.ToString("yyyy-MM-dd HH:mm:ss", CultureInfo.InvariantCulture);
            errorMessage = string.Empty;
            return true;
        }

        public static void ShowSuccess(Label label, string message)
        {
            label.Text = message;
            label.CssClass = "message-label message-success";
        }

        public static void ShowError(Label label, string message)
        {
            label.Text = message;
            label.CssClass = "message-label message-error";
        }

        public static void Clear(Label label)
        {
            label.Text = string.Empty;
            label.CssClass = string.Empty;
        }

        private static bool TryGetRequiredDateTimeInternal(string value, string fieldName, out DateTime parsedValue, out string errorMessage)
        {
            string cleanedValue;

            if (!TryGetRequiredText(value, fieldName, out cleanedValue, out errorMessage))
            {
                parsedValue = DateTime.MinValue;
                return false;
            }

            if (!DateTime.TryParseExact(cleanedValue, DateFormats, CultureInfo.InvariantCulture, DateTimeStyles.AssumeLocal, out parsedValue) &&
                !DateTime.TryParse(cleanedValue, CultureInfo.CurrentCulture, DateTimeStyles.AssumeLocal, out parsedValue))
            {
                errorMessage = fieldName + " must be a valid date or time.";
                return false;
            }

            errorMessage = string.Empty;
            return true;
        }
    }
}
