using System;
using System.Data;
using System.Data.SqlClient;
using System.Windows.Forms;

namespace PropertyRentalGUI
{
    public partial class frmPayment : Form
    {
        string cs = @"Server=DESKTOP-7KT8TL9\SQLEXPRESS;Database=property_rental1;Trusted_Connection=True;";

        public frmPayment() 
        { 
            InitializeComponent(); 
            this.Load += frmPayment_Load; 
        }

        private void frmPayment_Load(object sender, EventArgs e)
        {
            SqlConnection con = new SqlConnection(cs);
            SqlDataAdapter da = new SqlDataAdapter("SELECT * FROM Payment", con);
            DataTable dt = new DataTable();
            da.Fill(dt);
            dataGridView1.DataSource = dt;
        }

        private void button1_Click(object sender, EventArgs e)
        {
            if (textBox2.Text == "")
            {
                MessageBox.Show("Enter amount");
                return;
            }
            SqlConnection con = new SqlConnection(cs);
            con.Open();
            SqlCommand cmd = new SqlCommand("sp_AddPayment", con);
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.AddWithValue("@agreement_id", comboBox1.Text);
            cmd.Parameters.AddWithValue("@user_id", 1);
            cmd.Parameters.AddWithValue("@pay_date", dateTimePicker1.Value);
            cmd.Parameters.AddWithValue("@rent_month", dateTimePicker2.Value);
            cmd.Parameters.AddWithValue("@amount", textBox2.Text);
            cmd.Parameters.AddWithValue("@method", comboBox2.Text);
            cmd.Parameters.AddWithValue("@remarks", textBox3.Text);
            cmd.ExecuteNonQuery();
            con.Close();
            MessageBox.Show("Saved");
            frmPayment_Load(null, null);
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
            SqlCommand cmd = new SqlCommand("DELETE FROM Payment WHERE payment_id=@id", con);
            cmd.Parameters.AddWithValue("@id", textBox1.Text);
            cmd.ExecuteNonQuery();
            con.Close();
            MessageBox.Show("Deleted");
            frmPayment_Load(null, null);
        }

        private void button3_Click(object sender, EventArgs e)
        {
            textBox1.Text = "";
            textBox2.Text = "";
            textBox3.Text = "";
        }

        private void button4_Click(object sender, EventArgs e)
        {
            frmPayment_Load(null, null);
        }

        private void button5_Click(object sender, EventArgs e)
        {
            SqlConnection con = new SqlConnection(cs);
            SqlDataAdapter da = new SqlDataAdapter("SELECT * FROM Payment WHERE agreement_id LIKE '%" + textBox4.Text + "%'", con);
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
            textBox2.Text = dataGridView1.Rows[e.RowIndex].Cells[5].Value.ToString();
            comboBox2.Text = dataGridView1.Rows[e.RowIndex].Cells[6].Value.ToString();
            textBox3.Text = dataGridView1.Rows[e.RowIndex].Cells[7].Value.ToString();
        }
    }
}
