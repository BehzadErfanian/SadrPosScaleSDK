using System;
using System.Drawing;
using System.Threading.Tasks;
using System.Windows.Forms;
using Sadr.PosScale.Sdk.Compatibility;

namespace Sadr.PosScale.Compatibility.Sample
{
    /// <summary>Framework 4.0 / C# 4 public integration sample.</summary>
    public partial class MainForm : Form
    {
        private bool _busy, _closed;
        private long _samples, _changes, _staleReads, _invalidReads, _expiredDisplays, _communicationEpisodes;
        private bool _displayWasFresh;
        private ScaleReading _latest;

        /// <summary>Creates the branded sample and its component container.</summary>
        public MainForm()
        {
            InitializeComponent();
            using (var stream = typeof(MainForm).Assembly.GetManifestResourceStream("SADR.Brand.Logo"))
            using (var image = Image.FromStream(stream))
                brand.Image = new Bitmap(image);
        }

        private void OnReading(object sender, ScaleReading reading)
        {
            if (_closed || _busy) return;
            _latest = reading;
            if (reading.Status == ReadingStatus.Stale) ++_staleReads;
            else if (!reading.IsValid) ++_invalidReads;
            Render();
        }

        private void Render()
        {
            bool valid = !_busy && _latest != null && _latest.IsFresh;
            if (!_busy && _displayWasFresh && !valid && _latest != null && _latest.IsValid)
                ++_expiredDisplays;
            _displayWasFresh = valid;
            // Avoid unnecessary native control updates at every expiry tick.
            var nextWeight = valid ? string.Format("{0:0.000} kg", _latest.Kilograms) : "--.--- kg";
            if (weight.Text != nextWeight) weight.Text = nextWeight;
            var nextStatus = _busy ? "Command in progress" : (_latest == null ? "Waiting" :
                (valid ? "Valid weight" : _latest.Status == ReadingStatus.Valid ? "Stale" : _latest.Status.ToString()));
            var nextStability = "Stability: " + (valid ? _latest.Stability.ToString() : "Unknown");
            if (stability.Text != nextStability) stability.Text = nextStability;
            if (status.Text != nextStatus) status.Text = nextStatus;
            var diagnostics = string.Format("Stale reads: {0} | Invalid: {1} | Expired UI: {2} | IPC errors: {3}",
                _staleReads, _invalidReads, _expiredDisplays, _communicationEpisodes);
            if (diagnostic.Text != diagnostics) diagnostic.Text = diagnostics;
            zero.Enabled = tare.Enabled = clear.Enabled = manual.Enabled = valid;
        }

        private void OnSample(object sender, ScaleReading reading) { sampleCount.Text = "Samples: " + (++_samples); }
        private void OnChange(object sender, ScaleReading reading) { changeCount.Text = "Changes: " + (++_changes); }
        private void OnConnection(object sender, ScaleReading reading)
        {
            if (_closed) return;
            connection.Text = reading.IsConnected ? "Connected" : "Disconnected";
        }

        private void OnStability(object sender, ScaleReading reading)
        {
            if (_closed || _busy) return;
            stability.Text = "Stability: " + (reading.IsFresh ? reading.Stability.ToString() : "Unknown");
        }

        private void OnError(object sender, CommunicationErrorEventArgs e)
        {
            ++_communicationEpisodes;
            if (!_busy)
            {
                var sdkError = e.Error as PosScaleSdkException;
                result.Text = sdkError == null ? e.Error.GetType().Name + ": " + e.Error.Message : sdkError.ErrorCode;
                Render();
            }
        }
        private void OnExpiry(object sender, EventArgs e) { if (!_closed) Render(); }

        // C# 4 uses task continuations instead of async/await. The UI stays responsive.
        private void Run(Func<Task> command)
        {
            if (_closed || _busy || _latest == null || !_latest.IsFresh) return;
            _busy = true; _latest = null; Render();
            var scheduler = TaskScheduler.FromCurrentSynchronizationContext();
            try
            {
                command().ContinueWith(t =>
                {
                    // Observe any fault even if the form is closing.
                    var error = t.Exception;
                    if (_closed) return;
                    result.Text = t.IsCanceled || error != null
                        ? "Command failed or uncertain. Check scale before retry."
                        : "Command acknowledged.";
                    _busy = false;
                    Render();
                }, scheduler);
            }
            catch (Exception ex) { _busy = false; result.Text = ex.Message; Render(); }
        }

        private void ZeroClick(object sender, EventArgs e) { Run(() => scale.ZeroAsync()); }
        private void TareClick(object sender, EventArgs e) { Run(() => scale.TareAsync()); }
        private void ClearClick(object sender, EventArgs e) { Run(() => scale.ClearTareAsync()); }
        private void ManualClick(object sender, EventArgs e) { Run(() => scale.SetManualTareAsync((int)grams.Value)); }

        /// <summary>Start polling on the WinForms context.</summary>
        protected override void OnShown(EventArgs e) { base.OnShown(e); scale.StartMonitoring(); expiry.Start(); }
        /// <summary>Stop only the client, not the service.</summary>
        protected override void OnFormClosed(FormClosedEventArgs e)
        {
            _closed = true; expiry.Stop(); scale.StopMonitoring();
            if (brand.Image != null) brand.Image.Dispose();
            base.OnFormClosed(e);
        }
    }
}
