const express = require("express");
const router = express.Router();
const Payment = require("../models/Payment");

// Get payment history for a user
router.get("/history/:userId", async (req, res) => {
    try {
        const payments = await Payment.find({ userId: req.params.userId }).sort({ createdAt: -1 });
        res.json(payments);
    } catch (err) {
        res.status(500).json({ error: err.message });
    }
});

// Process a payment (Simulated)
router.post("/process", async (req, res) => {
    try {
        const payment = new Payment({
            ...req.body,
            status: "Completed",
            transactionId: "TXN" + Math.floor(Math.random() * 100000000)
        });
        await payment.save();
        res.status(201).json(payment);
    } catch (err) {
        res.status(500).json({ error: err.message });
    }
});

module.exports = router;
