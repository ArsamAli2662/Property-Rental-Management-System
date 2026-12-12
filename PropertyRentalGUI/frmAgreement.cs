using System;
using System.Data;
using System.Data.SqlClient;
using System.Windows.Forms;

namespace PropertyRentalGUI
{
    public partial class frmAgreement : Form
    {
        string cs = @"Server=DESKTOP-7KT8TL9\SQLEXPRESS;Database=property_rental1;Trusted_Connection=True;";

        public frmAgreement() 
        {
            InitializeComponent();
            this.Load += frmAgreement_Load;
        }

        private void frmAgreement_Load(object sender, EventArgs e)
        {
            SqlConnection con = new SqlConnection(cs);
            SqlDataAdapter da = new SqlDataAdapter("SELECT * FROM Rental_Agreement", con);
            DataTable dt = new DataTable();
            da.Fill(dt);
            dataGridView1.DataSource = dt;
        }

        private void button1_Click(object sender, EventArgs e)
        {
            SqlConnection con = new SqlConnection(cs);
            con.Open();
            SqlCommand cmd = new SqlCommand("sp_AddAgreement", con);
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.AddWithValue("@property_id", comboBox1.Text);
            cmd.Parameters.AddWithValue("@tenant_id", comboBox2.Text);
            cmd.Parameters.AddWithValue("@start_date", dateTimePicker1.Value);
            cmd.Parameters.AddWithValue("@end_date", dateTimePicker2.Value);
            cmd.Parameters.AddWithValue("@agreed_rent", textBox2.Text);
            cmd.Parameters.AddWithValue("@deposit", textBox3.Text);
            cmd.ExecuteNonQuery();
            con.Close();
            MessageBox.Show("Saved");
            frmAgreement_Load(null, null);
        }

        private void button2_Click(object sender, EventArgs e)
        {
            if (textBox1.Text == "") 
            {
                MessageBox.Show("First click a row in the table."); 
                return; 
            }
            SqlConnection con = new SqlConnection(cs);
            con.Open();
            SqlCommand cmd = new SqlCommand("sp_TerminateAgreement", con);
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.AddWithValue("@agreement_id", textBox1.Text);
            cmd.ExecuteNonQuery();
            con.Close();
            MessageBox.Show("Terminated");
            frmAgreement_Load(null, null);
        }

        private void button3_Click(object sender, EventArgs e)
        {
            textBox1.Text = "";
            textBox2.Text = "";
            textBox3.Text = "";
        }

        private void button4_Click(object sender, EventArgs e)
        {
            frmAgreement_Load(null, null);
        }

        private void button5_Click(object sender, EventArgs e)
        {
            SqlConnection con = new SqlConnection(cs);
            SqlDataAdapter da = new SqlDataAdapter("SELECT * FROM Rental_Agreement WHERE agreement_id LIKE '%" + textBox4.Text + "%'", con);
            DataTable dt = new DataTable();
            da.Fill(dt);
            dataGridView1.DataSource = dt;
        }

        private void dataGridView1_CellClick(object sender, DataGridViewCellEventArgs e)
        {
            if (e.RowIndex < 0)
            { 
                return; 
            }
            textBox1.Text = dataGridView1.Rows[e.RowIndex].Cells[0].Value.ToString();
            comboBox1.Text = dataGridView1.Rows[e.RowIndex].Cells[1].Value.ToString();
            comboBox2.Text = dataGridView1.Rows[e.RowIndex].Cells[2].Value.ToString();
            textBox2.Text = dataGridView1.Rows[e.RowIndex].Cells[5].Value.ToString();
            textBox3.Text = dataGridView1.Rows[e.RowIndex].Cells[6].Value.ToString();
        }
    }
}
