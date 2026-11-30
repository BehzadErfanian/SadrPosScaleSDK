Imports System
Imports System.Drawing
Imports System.Globalization
Imports System.Threading.Tasks
Imports System.Windows.Forms
Imports Sadr.PosScale.Sdk.Compatibility

Public Partial Class MainForm
    Private latest As ScaleReading
    Private busy As Boolean
    Private closed As Boolean
    Private samples As Long
    Private changes As Long
    Private errors As Long

    Public Sub New()
        InitializeComponent()
        Using stream = GetType(MainForm).Assembly.GetManifestResourceStream("SADR.Brand.Logo")
            Using original = Image.FromStream(stream)
                Brand.Image = New Bitmap(original)
            End Using
        End Using
    End Sub

    Protected Overrides Sub OnShown(e As EventArgs)
        MyBase.OnShown(e)
        Scale.StartMonitoring()
        Expiry.Start()
    End Sub

    Protected Overrides Sub OnFormClosed(e As FormClosedEventArgs)
        closed = True
        Expiry.Stop()
        Scale.StopMonitoring()
        If Brand.Image IsNot Nothing Then Brand.Image.Dispose()
        MyBase.OnFormClosed(e)
    End Sub

    Private Sub OnReading(sender As Object, e As ScaleReading) Handles Scale.ReadingReceived
        If closed OrElse busy Then Return
        latest = e
        Render()
    End Sub

    Private Sub OnSample(sender As Object, e As ScaleReading) Handles Scale.WeightSampleReceived
        samples += 1
        SampleCount.Text = "Samples: " & samples.ToString()
    End Sub

    Private Sub OnChange(sender As Object, e As ScaleReading) Handles Scale.WeightChanged
        changes += 1
        ChangeCount.Text = "Changes: " & changes.ToString()
    End Sub

    Private Sub OnConnection(sender As Object, e As ScaleReading) Handles Scale.ConnectionChanged
        ConnectionLabel.Text = If(e.IsConnected, "Connected", "Disconnected")
    End Sub

    Private Sub OnStability(sender As Object, e As ScaleReading) Handles Scale.StabilityChanged
        If Not busy Then StabilityLabel.Text = If(e.IsFresh, e.Stability.ToString(), "Unknown")
    End Sub

    Private Sub OnCommunicationError(sender As Object, e As CommunicationErrorEventArgs) Handles Scale.CommunicationError
        errors += 1
        ErrorCount.Text = "IPC errors: " & errors.ToString()
        If Not busy Then
            Dim sdkError = TryCast(e.Error, PosScaleSdkException)
            ResultLabel.Text = If(sdkError Is Nothing, e.Error.GetType().Name, sdkError.ErrorCode)
        End If
    End Sub

    Private Sub OnExpiry(sender As Object, e As EventArgs) Handles Expiry.Tick
        If Not closed Then Render()
    End Sub

    Private Sub Render()
        Dim valid = Not busy AndAlso latest IsNot Nothing AndAlso latest.IsFresh
        Dim nextText = If(valid, latest.Kilograms.Value.ToString("0.000", CultureInfo.InvariantCulture) & " kg", "--.--- kg")
        If WeightLabel.Text <> nextText Then WeightLabel.Text = nextText
        StabilityLabel.Text = If(valid, latest.Stability.ToString(), "Unknown")
        StatusLabel.Text = If(busy, "Command in progress", If(latest Is Nothing, "Waiting", If(valid, "Valid", If(latest.Status = ReadingStatus.Valid, "Stale", latest.Status.ToString()))))
        ZeroButton.Enabled = valid
        TareButton.Enabled = valid
        ClearButton.Enabled = valid
        ManualButton.Enabled = valid
        Grams.Enabled = Not busy
    End Sub

    ' VB 2010 / Framework 4.0: continuation on UI scheduler, never block the UI.
    Private Sub ExecuteCommand(command As Func(Of Task))
        If closed OrElse busy OrElse latest Is Nothing OrElse Not latest.IsFresh Then Return
        busy = True
        latest = Nothing
        Render()
        Dim scheduler = TaskScheduler.FromCurrentSynchronizationContext()
        Try
            Dim pending = command()
            pending.ContinueWith(Sub(t)
                                     Dim fault = t.Exception
                                     If closed Then Return
                                     ResultLabel.Text = If(t.IsCanceled OrElse fault IsNot Nothing,
                                                           "Failed or uncertain. Inspect scale before retry.",
                                                           "Command acknowledged.")
                                     busy = False
                                     Render()
                                 End Sub, scheduler)
        Catch ex As Exception
            busy = False
            ResultLabel.Text = "Failed or uncertain: " & ex.GetType().Name
            Render()
        End Try
    End Sub

    Private Sub ZeroClick(sender As Object, e As EventArgs) Handles ZeroButton.Click
        ExecuteCommand(Function() Scale.ZeroAsync())
    End Sub
    Private Sub TareClick(sender As Object, e As EventArgs) Handles TareButton.Click
        ExecuteCommand(Function() Scale.TareAsync())
    End Sub
    Private Sub ClearClick(sender As Object, e As EventArgs) Handles ClearButton.Click
        ExecuteCommand(Function() Scale.ClearTareAsync())
    End Sub
    Private Sub ManualClick(sender As Object, e As EventArgs) Handles ManualButton.Click
        Dim value = Decimal.ToInt32(Grams.Value)
        ExecuteCommand(Function() Scale.SetManualTareAsync(value))
    End Sub
End Class
