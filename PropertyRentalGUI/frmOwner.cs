using System;
using System.Data;
using System.Data.SqlClient;
using System.Windows.Forms;

namespace PropertyRentalGUI
{
    public partial class frmOwner : Form
    {
        string cs = @"Server=DESKTOP-7KT8TL9\SQLEXPRESS;Database=property_rental1;Trusted_Connection=True;";

        public frmOwner() 
        { 
            InitializeComponent();
            this.Load += frmOwner_Load;
        }

        private void frmOwner_Load(object sender, EventArgs e)
        {
            SqlConnection con = new SqlConnection(cs);
            SqlDataAdapter da = new SqlDataAdapter("SELECT * FROM Owner", con);
            DataTable dt = new DataTable();
            da.Fill(dt);
            dataGridView1.DataSource = dt;
        }

        private void button1_Click(object sender, EventArgs e)
        {
            if (textBox2.Text == "")
            {
                MessageBox.Show("Enter name");
                return;
            }
            SqlConnection con = new SqlConnection(cs);
            con.Open();
            SqlCommand cmd = new SqlCommand("sp_AddOwner", con);
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.AddWithValue("@name", textBox2.Text);
            cmd.Parameters.AddWithValue("@phone", textBox3.Text);
            cmd.Parameters.AddWithValue("@email", textBox4.Text);
            cmd.Parameters.AddWithValue("@cnic", textBox5.Text);
            cmd.Parameters.AddWithValue("@address", textBox6.Text);
            cmd.ExecuteNonQuery();
            con.Close();
            MessageBox.Show("Saved");
            frmOwner_Load(null, null);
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
            SqlCommand cmd = new SqlCommand("UPDATE Owner SET name=@n, phone=@p, email=@e, cnic=@c, address=@a WHERE owner_id=@id", con);
            cmd.Parameters.AddWithValue("@n", textBox2.Text);
            cmd.Parameters.AddWithValue("@p", textBox3.Text);
            cmd.Parameters.AddWithValue("@e", textBox4.Text);
            cmd.Parameters.AddWithValue("@c", textBox5.Text);
            cmd.Parameters.AddWithValue("@a", textBox6.Text);
            cmd.Parameters.AddWithValue("@id", textBox1.Text);
            cmd.ExecuteNonQuery();
            con.Close();
            MessageBox.Show("Updated");
            frmOwner_Load(null, null);
        }

        private void button3_Click(object sender, EventArgs e)
        {
            if (textBox1.Text == "") 
            { 
                MessageBox.Show("First click a row in the table."); 
                return; 
            }
            SqlConnection con = new SqlConnection(cs);
            con.Open();
            SqlCommand check = new SqlCommand("SELECT COUNT(*) FROM Property WHERE owner_id=@id", con);
            check.Parameters.AddWithValue("@id", textBox1.Text);
            int n = (int)check.ExecuteScalar();
            if (n > 0) { MessageBox.Show("This owner has properties. Delete the properties first."); con.Close(); return; }
            SqlCommand cmd = new SqlCommand("DELETE FROM Owner WHERE owner_id=@id", con);
            cmd.Parameters.AddWithValue("@id", textBox1.Text);
            cmd.ExecuteNonQuery();
            con.Close();
            MessageBox.Show("Deleted");
            frmOwner_Load(null, null);
        }

        private void button4_Click(object sender, EventArgs e)
        {
            textBox1.Text = "";
            textBox2.Text = "";
            textBox3.Text = "";
            textBox4.Text = "";
            textBox5.Text = "";
            textBox6.Text = "";
        }

        private void button5_Click(object sender, EventArgs e)
        {
            frmOwner_Load(null, null);
        }

        private void button6_Click(object sender, EventArgs e)
        {
            SqlConnection con = new SqlConnection(cs);
            SqlDataAdapter da = new SqlDataAdapter("SELECT * FROM Owner WHERE name LIKE '%" + textBox7.Text + "%'", con);
            DataTable dt = new DataTable();
            da.Fill(dt);
            dataGridView1.DataSource = dt;
        }

        private void dataGridView1_CellClick(object sender, DataGridViewCellEventArgs e)
        {
            if (e.RowIndex < 0) { return; }
            textBox1.Text = dataGridView1.Rows[e.RowIndex].Cells[0].Value.ToString();
            textBox2.Text = dataGridView1.Rows[e.RowIndex].Cells[1].Value.ToString();
            textBox3.Text = dataGridView1.Rows[e.RowIndex].Cells[2].Value.ToString();
            textBox4.Text = dataGridView1.Rows[e.RowIndex].Cells[3].Value.ToString();
            textBox5.Text = dataGridView1.Rows[e.RowIndex].Cells[4].Value.ToString();
            textBox6.Text = dataGridView1.Rows[e.RowIndex].Cells[5].Value.ToString();
        }
    }
}
