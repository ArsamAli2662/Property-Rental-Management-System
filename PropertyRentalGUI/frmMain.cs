using System;
using System.Windows.Forms;

namespace PropertyRentalGUI
{
    public partial class frmMain : Form
    {
        public frmMain() { InitializeComponent(); }

        private void button1_Click(object sender, EventArgs e) { frmOwner f = new frmOwner(); f.ShowDialog(); }
        private void button2_Click(object sender, EventArgs e) { frmTenant f = new frmTenant(); f.ShowDialog(); }
        private void button3_Click(object sender, EventArgs e) { frmProperty f = new frmProperty(); f.ShowDialog(); }
        private void button4_Click(object sender, EventArgs e) { frmAgreement f = new frmAgreement(); f.ShowDialog(); }
        private void button5_Click(object sender, EventArgs e) { frmPayment f = new frmPayment(); f.ShowDialog(); }
        private void button6_Click(object sender, EventArgs e) { frmReports f = new frmReports(); f.ShowDialog(); }
        private void button7_Click(object sender, EventArgs e) { Close(); }
        private void button8_Click(object sender, EventArgs e) { Application.Exit(); }
    }
}
