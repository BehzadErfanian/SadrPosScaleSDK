using System;
using System.ComponentModel;
using System.Drawing;
using System.Windows.Forms;
using Sadr.PosScale.Sdk.Compatibility;

namespace Sadr.PosScale.Compatibility.Sample
{
    partial class MainForm
    {
        private IContainer components;
        private PosScaleComponent scale;
        private PictureBox brand;
        private Label title, weight, status, connection, stability, result, sampleCount, changeCount, diagnostic;
        private Button zero, tare, clear, manual;
        private NumericUpDown grams;
        private Timer expiry;

        protected override void Dispose(bool disposing)
        {
            if (disposing && components != null) components.Dispose();
            base.Dispose(disposing);
        }

        #region Windows Forms Designer generated code

        private void InitializeComponent()
        {
            this.components = new System.ComponentModel.Container();
            this.scale = new Sadr.PosScale.Sdk.Compatibility.PosScaleComponent(this.components);
            this.expiry = new System.Windows.Forms.Timer(this.components);
            this.brand = new System.Windows.Forms.PictureBox();
            this.title = new System.Windows.Forms.Label();
            this.weight = new System.Windows.Forms.Label();
            this.status = new System.Windows.Forms.Label();
            this.connection = new System.Windows.Forms.Label();
            this.stability = new System.Windows.Forms.Label();
            this.result = new System.Windows.Forms.Label();
            this.sampleCount = new System.Windows.Forms.Label();
            this.changeCount = new System.Windows.Forms.Label();
            this.diagnostic = new System.Windows.Forms.Label();
            this.zero = new System.Windows.Forms.Button();
            this.tare = new System.Windows.Forms.Button();
            this.clear = new System.Windows.Forms.Button();
            this.manual = new System.Windows.Forms.Button();
            this.grams = new System.Windows.Forms.NumericUpDown();
            ((System.ComponentModel.ISupportInitialize)(this.brand)).BeginInit();
            ((System.ComponentModel.ISupportInitialize)(this.grams)).BeginInit();
            this.SuspendLayout();
            //
            // scale — nonvisual component in the component tray
            //
            this.scale.MonitorInterval = 100;
            this.scale.ReadingReceived += new System.EventHandler<ScaleReading>(this.OnReading);
            this.scale.WeightSampleReceived += new System.EventHandler<ScaleReading>(this.OnSample);
            this.scale.WeightChanged += new System.EventHandler<ScaleReading>(this.OnChange);
            this.scale.ConnectionChanged += new System.EventHandler<ScaleReading>(this.OnConnection);
            this.scale.StabilityChanged += new System.EventHandler<ScaleReading>(this.OnStability);
            this.scale.CommunicationError += new System.EventHandler<CommunicationErrorEventArgs>(this.OnError);
            //
            // expiry
            //
            this.expiry.Interval = 100;
            this.expiry.Tick += new System.EventHandler(this.OnExpiry);
            //
            // brand
            //
            this.brand.Location = new System.Drawing.Point(16, 12);
            this.brand.Name = "brand";
            this.brand.Size = new System.Drawing.Size(104, 48);
            this.brand.SizeMode = System.Windows.Forms.PictureBoxSizeMode.Zoom;
            this.brand.TabStop = false;
            //
            // title
            //
            this.title.Location = new System.Drawing.Point(132, 12);
            this.title.Name = "title";
            this.title.Size = new System.Drawing.Size(380, 48);
            this.title.Text = "Powered by SADR POS Scale\nC# Windows Forms SDK";
            this.title.TextAlign = System.Drawing.ContentAlignment.MiddleLeft;
            //
            // weight
            //
            this.weight.Location = new System.Drawing.Point(16, 72);
            this.weight.Name = "weight";
            this.weight.Size = new System.Drawing.Size(496, 88);
            this.weight.Font = new System.Drawing.Font("Segoe UI", 30F);
            this.weight.Text = "--.--- kg";
            this.weight.BackColor = System.Drawing.Color.FromArgb(20, 43, 62);
            this.weight.ForeColor = System.Drawing.Color.White;
            this.weight.TextAlign = System.Drawing.ContentAlignment.MiddleCenter;
            //
            // status, connection, stability
            //
            this.status.Location = new System.Drawing.Point(16, 168);
            this.status.Name = "status";
            this.status.Size = new System.Drawing.Size(160, 25);
            this.status.Text = "Waiting";
            this.connection.Location = new System.Drawing.Point(184, 168);
            this.connection.Name = "connection";
            this.connection.Size = new System.Drawing.Size(156, 25);
            this.connection.Text = "Connection: unknown";
            this.stability.Location = new System.Drawing.Point(348, 168);
            this.stability.Name = "stability";
            this.stability.Size = new System.Drawing.Size(164, 25);
            this.stability.Text = "Stability: Unknown";
            //
            // zero
            //
            this.zero.Location = new System.Drawing.Point(16, 204);
            this.zero.Name = "zero";
            this.zero.Size = new System.Drawing.Size(156, 38);
            this.zero.Text = "Zero";
            this.zero.Enabled = false;
            this.zero.Click += new System.EventHandler(this.ZeroClick);
            //
            // tare
            //
            this.tare.Location = new System.Drawing.Point(186, 204);
            this.tare.Name = "tare";
            this.tare.Size = new System.Drawing.Size(156, 38);
            this.tare.Text = "Tare";
            this.tare.Enabled = false;
            this.tare.Click += new System.EventHandler(this.TareClick);
            //
            // clear
            //
            this.clear.Location = new System.Drawing.Point(356, 204);
            this.clear.Name = "clear";
            this.clear.Size = new System.Drawing.Size(156, 38);
            this.clear.Text = "Clear tare";
            this.clear.Enabled = false;
            this.clear.Click += new System.EventHandler(this.ClearClick);
            //
            // grams
            //
            this.grams.Location = new System.Drawing.Point(16, 256);
            this.grams.Name = "grams";
            this.grams.Size = new System.Drawing.Size(156, 24);
            this.grams.Minimum = 1;
            this.grams.Maximum = 9990;
            this.grams.Value = 250;
            //
            // manual
            //
            this.manual.Location = new System.Drawing.Point(186, 250);
            this.manual.Name = "manual";
            this.manual.Size = new System.Drawing.Size(326, 36);
            this.manual.Text = "Manual tare (grams)";
            this.manual.Enabled = false;
            this.manual.Click += new System.EventHandler(this.ManualClick);
            //
            // counters and result
            //
            this.sampleCount.Location = new System.Drawing.Point(16, 300);
            this.sampleCount.Name = "sampleCount";
            this.sampleCount.Size = new System.Drawing.Size(240, 24);
            this.sampleCount.Text = "Samples: 0";
            this.changeCount.Location = new System.Drawing.Point(272, 300);
            this.changeCount.Name = "changeCount";
            this.changeCount.Size = new System.Drawing.Size(240, 24);
            this.changeCount.Text = "Changes: 0";
            this.diagnostic.Location = new System.Drawing.Point(16, 326);
            this.diagnostic.Name = "diagnostic";
            this.diagnostic.Size = new System.Drawing.Size(496, 22);
            this.diagnostic.Text = "Stale reads: 0 | Invalid: 0 | Expired UI: 0 | IPC errors: 0";
            this.result.Location = new System.Drawing.Point(16, 350);
            this.result.Name = "result";
            this.result.Size = new System.Drawing.Size(496, 38);
            //
            // MainForm
            //
            this.AutoScaleDimensions = new System.Drawing.SizeF(6F, 13F);
            this.AutoScaleMode = System.Windows.Forms.AutoScaleMode.Font;
            this.ClientSize = new System.Drawing.Size(528, 400);
            this.Controls.Add(this.brand);
            this.Controls.Add(this.title);
            this.Controls.Add(this.weight);
            this.Controls.Add(this.status);
            this.Controls.Add(this.connection);
            this.Controls.Add(this.stability);
            this.Controls.Add(this.zero);
            this.Controls.Add(this.tare);
            this.Controls.Add(this.clear);
            this.Controls.Add(this.grams);
            this.Controls.Add(this.manual);
            this.Controls.Add(this.sampleCount);
            this.Controls.Add(this.changeCount);
            this.Controls.Add(this.diagnostic);
            this.Controls.Add(this.result);
            this.FormBorderStyle = System.Windows.Forms.FormBorderStyle.FixedDialog;
            this.MaximizeBox = false;
            this.Name = "MainForm";
            this.StartPosition = System.Windows.Forms.FormStartPosition.CenterScreen;
            this.Text = "SADR POS Scale - SDK component sample";
            ((System.ComponentModel.ISupportInitialize)(this.brand)).EndInit();
            ((System.ComponentModel.ISupportInitialize)(this.grams)).EndInit();
            this.ResumeLayout(false);
        }

        #endregion
    }
}
