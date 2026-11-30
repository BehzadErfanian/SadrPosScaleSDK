<Global.Microsoft.VisualBasic.CompilerServices.DesignerGenerated()>
Partial Class MainForm
    Inherits System.Windows.Forms.Form

    Private components As System.ComponentModel.IContainer
    Friend WithEvents Scale As Sadr.PosScale.Sdk.Compatibility.PosScaleComponent
    Friend WithEvents Expiry As System.Windows.Forms.Timer
    Friend WithEvents Brand As System.Windows.Forms.PictureBox
    Friend WithEvents TitleLabel As System.Windows.Forms.Label
    Friend WithEvents WeightLabel As System.Windows.Forms.Label
    Friend WithEvents ConnectionLabel As System.Windows.Forms.Label
    Friend WithEvents StabilityLabel As System.Windows.Forms.Label
    Friend WithEvents StatusLabel As System.Windows.Forms.Label
    Friend WithEvents ZeroButton As System.Windows.Forms.Button
    Friend WithEvents TareButton As System.Windows.Forms.Button
    Friend WithEvents ClearButton As System.Windows.Forms.Button
    Friend WithEvents Grams As System.Windows.Forms.NumericUpDown
    Friend WithEvents ManualButton As System.Windows.Forms.Button
    Friend WithEvents SampleCount As System.Windows.Forms.Label
    Friend WithEvents ChangeCount As System.Windows.Forms.Label
    Friend WithEvents ErrorCount As System.Windows.Forms.Label
    Friend WithEvents ResultLabel As System.Windows.Forms.Label

    <System.Diagnostics.DebuggerNonUserCode()>
    Protected Overrides Sub Dispose(disposing As Boolean)
        Try
            If disposing AndAlso components IsNot Nothing Then components.Dispose()
        Finally
            MyBase.Dispose(disposing)
        End Try
    End Sub

    <System.Diagnostics.DebuggerStepThrough()>
    Private Sub InitializeComponent()
        Me.components = New System.ComponentModel.Container()
        Me.Scale = New Sadr.PosScale.Sdk.Compatibility.PosScaleComponent(Me.components)
        Me.Expiry = New System.Windows.Forms.Timer(Me.components)
        Me.Brand = New System.Windows.Forms.PictureBox()
        Me.TitleLabel = New System.Windows.Forms.Label()
        Me.WeightLabel = New System.Windows.Forms.Label()
        Me.ConnectionLabel = New System.Windows.Forms.Label()
        Me.StabilityLabel = New System.Windows.Forms.Label()
        Me.StatusLabel = New System.Windows.Forms.Label()
        Me.ZeroButton = New System.Windows.Forms.Button()
        Me.TareButton = New System.Windows.Forms.Button()
        Me.ClearButton = New System.Windows.Forms.Button()
        Me.Grams = New System.Windows.Forms.NumericUpDown()
        Me.ManualButton = New System.Windows.Forms.Button()
        Me.SampleCount = New System.Windows.Forms.Label()
        Me.ChangeCount = New System.Windows.Forms.Label()
        Me.ErrorCount = New System.Windows.Forms.Label()
        Me.ResultLabel = New System.Windows.Forms.Label()
        CType(Me.Brand, System.ComponentModel.ISupportInitialize).BeginInit()
        CType(Me.Grams, System.ComponentModel.ISupportInitialize).BeginInit()
        Me.SuspendLayout()
        Me.Scale.MonitorInterval = 100
        Me.Expiry.Interval = 100
        Me.Brand.Location = New System.Drawing.Point(16, 12)
        Me.Brand.Name = "Brand"
        Me.Brand.Size = New System.Drawing.Size(108, 44)
        Me.TitleLabel.Location = New System.Drawing.Point(136, 20)
        Me.TitleLabel.Name = "TitleLabel"
        Me.TitleLabel.Size = New System.Drawing.Size(360, 32)
        Me.TitleLabel.Text = "Powered by SADR POS Scale"
        Me.WeightLabel.Location = New System.Drawing.Point(16, 68)
        Me.WeightLabel.Name = "WeightLabel"
        Me.WeightLabel.Size = New System.Drawing.Size(480, 76)
        Me.WeightLabel.Text = "--.--- kg"
        Me.ConnectionLabel.Location = New System.Drawing.Point(16, 152)
        Me.ConnectionLabel.Name = "ConnectionLabel"
        Me.ConnectionLabel.Size = New System.Drawing.Size(150, 26)
        Me.ConnectionLabel.Text = "Disconnected"
        Me.StabilityLabel.Location = New System.Drawing.Point(180, 152)
        Me.StabilityLabel.Name = "StabilityLabel"
        Me.StabilityLabel.Size = New System.Drawing.Size(150, 26)
        Me.StabilityLabel.Text = "Unknown"
        Me.StatusLabel.Location = New System.Drawing.Point(350, 152)
        Me.StatusLabel.Name = "StatusLabel"
        Me.StatusLabel.Size = New System.Drawing.Size(146, 26)
        Me.StatusLabel.Text = "Waiting"
        Me.ZeroButton.Location = New System.Drawing.Point(16, 190)
        Me.ZeroButton.Name = "ZeroButton"
        Me.ZeroButton.Size = New System.Drawing.Size(150, 40)
        Me.ZeroButton.Text = "Zero"
        Me.ZeroButton.Enabled = False
        Me.TareButton.Location = New System.Drawing.Point(180, 190)
        Me.TareButton.Name = "TareButton"
        Me.TareButton.Size = New System.Drawing.Size(150, 40)
        Me.TareButton.Text = "Tare"
        Me.TareButton.Enabled = False
        Me.ClearButton.Location = New System.Drawing.Point(344, 190)
        Me.ClearButton.Name = "ClearButton"
        Me.ClearButton.Size = New System.Drawing.Size(152, 40)
        Me.ClearButton.Text = "Clear tare"
        Me.ClearButton.Enabled = False
        Me.Grams.Location = New System.Drawing.Point(16, 244)
        Me.Grams.Name = "Grams"
        Me.Grams.Size = New System.Drawing.Size(150, 30)
        Me.ManualButton.Location = New System.Drawing.Point(180, 240)
        Me.ManualButton.Name = "ManualButton"
        Me.ManualButton.Size = New System.Drawing.Size(316, 38)
        Me.ManualButton.Text = "Manual tare (grams)"
        Me.ManualButton.Enabled = False
        Me.SampleCount.Location = New System.Drawing.Point(16, 292)
        Me.SampleCount.Name = "SampleCount"
        Me.SampleCount.Size = New System.Drawing.Size(150, 26)
        Me.SampleCount.Text = "Samples: 0"
        Me.ChangeCount.Location = New System.Drawing.Point(180, 292)
        Me.ChangeCount.Name = "ChangeCount"
        Me.ChangeCount.Size = New System.Drawing.Size(150, 26)
        Me.ChangeCount.Text = "Changes: 0"
        Me.ErrorCount.Location = New System.Drawing.Point(344, 292)
        Me.ErrorCount.Name = "ErrorCount"
        Me.ErrorCount.Size = New System.Drawing.Size(152, 26)
        Me.ErrorCount.Text = "IPC errors: 0"
        Me.ResultLabel.Location = New System.Drawing.Point(16, 326)
        Me.ResultLabel.Name = "ResultLabel"
        Me.ResultLabel.Size = New System.Drawing.Size(480, 50)
        Me.ResultLabel.Text = "Waiting for Runtime"
        Me.Brand.SizeMode = System.Windows.Forms.PictureBoxSizeMode.Zoom
        Me.WeightLabel.Font = New System.Drawing.Font("Tahoma", 32.0!, System.Drawing.FontStyle.Bold)
        Me.WeightLabel.TextAlign = System.Drawing.ContentAlignment.MiddleCenter
        Me.Grams.Minimum = 1D
        Me.Grams.Maximum = 9990D
        Me.Grams.Value = 250D
        Me.AutoScaleMode = System.Windows.Forms.AutoScaleMode.Font
        Me.ClientSize = New System.Drawing.Size(512, 390)
        Me.FormBorderStyle = System.Windows.Forms.FormBorderStyle.FixedSingle
        Me.MaximizeBox = False
        Me.StartPosition = System.Windows.Forms.FormStartPosition.CenterScreen
        Me.Text = "SADR POS Scale - VB.NET Sample"
        Me.Controls.Add(Me.Brand)
        Me.Controls.Add(Me.TitleLabel)
        Me.Controls.Add(Me.WeightLabel)
        Me.Controls.Add(Me.ConnectionLabel)
        Me.Controls.Add(Me.StabilityLabel)
        Me.Controls.Add(Me.StatusLabel)
        Me.Controls.Add(Me.ZeroButton)
        Me.Controls.Add(Me.TareButton)
        Me.Controls.Add(Me.ClearButton)
        Me.Controls.Add(Me.Grams)
        Me.Controls.Add(Me.ManualButton)
        Me.Controls.Add(Me.SampleCount)
        Me.Controls.Add(Me.ChangeCount)
        Me.Controls.Add(Me.ErrorCount)
        Me.Controls.Add(Me.ResultLabel)
        CType(Me.Brand, System.ComponentModel.ISupportInitialize).EndInit()
        CType(Me.Grams, System.ComponentModel.ISupportInitialize).EndInit()
        Me.ResumeLayout(False)
    End Sub
End Class
