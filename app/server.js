const express = require("express");
const os = require("os");

const app = express();

const PORT = process.env.PORT || 3000;

// Home
app.get("/", (req, res) => {
    res.json({
        application: "High Availability Demo",
        status: "Running",
        hostname: os.hostname(),
        cpu: os.cpus().length,
        platform: os.platform(),
        memory: `${Math.round(os.totalmem() / 1024 / 1024)} MB`
    });
});

// Health Check
app.get("/health", (req, res) => {
    res.status(200).send("OK");
});

// Readiness Probe
app.get("/ready", (req, res) => {
    res.status(200).send("READY");
});

// CPU Stress Endpoint
app.get("/cpu", (req, res) => {

    const start = Date.now();

    while (Date.now() - start < 5000) {
        Math.sqrt(Math.random() * 100000);
    }

    res.json({
        message: "CPU Load Generated",
        hostname: os.hostname()
    });

});

// Memory Information
app.get("/memory", (req, res) => {

    const used = process.memoryUsage();

    res.json({
        rss: used.rss,
        heapTotal: used.heapTotal,
        heapUsed: used.heapUsed,
        external: used.external
    });

});

// Environment Variables
app.get("/env", (req, res) => {
    res.json(process.env);
});

app.listen(PORT, () => {
    console.log(`Application running on port ${PORT}`);
});