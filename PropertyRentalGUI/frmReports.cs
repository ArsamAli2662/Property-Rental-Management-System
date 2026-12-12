using System;
using System.Data;
using System.Data.SqlClient;
using System.Windows.Forms;

namespace PropertyRentalGUI
{
    public partial class frmReports : Form
    {
        string cs = @"Server=DESKTOP-7KT8TL9\SQLEXPRESS;Database=property_rental1;Trusted_Connection=True;";

        public frmReports() 
        { 
            InitializeComponent(); 
        }

        private void button1_Click(object sender, EventArgs e)
        {
            string filter = textBox1.Text.Trim();
            string sql;
            SqlDataAdapter da;

            using (SqlConnection con = new SqlConnection(cs))
            {
                switch (comboBox1.Text)
                {
                    case "All Properties":
                        sql = "SELECT * FROM Property";
                        da = new SqlDataAdapter(sql, con);
                        break;
                    case "All Tenants":
                        sql = "SELECT * FROM Tenant";
                        da = new SqlDataAdapter(sql, con);
                        break;
                    case "All Agreements":
                        sql = "SELECT * FROM Rental_Agreement";
                        da = new SqlDataAdapter(sql, con);
                        break;
                    case "All Payments":
                        sql = "SELECT * FROM Payment";
                        da = new SqlDataAdapter(sql, con);
                        break;
                    case "Payment Summary by Method":
                        sql = "SELECT method, COUNT(*) AS PaymentCount, SUM(amount) AS TotalAmount " +
                              "FROM Payment GROUP BY method ORDER BY method";
                        da = new SqlDataAdapter(sql, con);
                        break;
                    case "Properties by City":
                        sql = "SELECT * FROM Property WHERE city LIKE @filter ORDER BY city";
                        da = new SqlDataAdapter(sql, con);
                        da.SelectCommand.Parameters.AddWithValue("@filter", "%" + filter + "%");
                        break;
                    case "Agreements by Status":
                        sql = "SELECT * FROM Rental_Agreement WHERE status LIKE @filter ORDER BY status";
                        da = new SqlDataAdapter(sql, con);
                        da.SelectCommand.Parameters.AddWithValue("@filter", "%" + filter + "%");
                        break;
                    default:
                        MessageBox.Show("Select a report.");
                        return;
                }

                using (da)
                {
                    DataTable dt = new DataTable();
                    da.Fill(dt);
                    dataGridView1.DataSource = dt;
                    label4.Text = "Total rows: " + dt.Rows.Count;
                }
            }
        }
    }
}
