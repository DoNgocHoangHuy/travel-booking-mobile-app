const express = require("express");
const router = express.Router();
const SupportTicket = require("../models/SupportTicket");

// Get tickets for a user
router.get("/user/:userId", async (req, res) => {
    try {
        const tickets = await SupportTicket.find({ userId: req.params.userId }).sort({ createdAt: -1 });
        res.json(tickets);
    } catch (err) {
        res.status(500).json({ error: err.message });
    }
});

// Create a new ticket
router.post("/", async (req, res) => {
    try {
        const ticket = new SupportTicket(req.body);
        await ticket.save();
        res.status(201).json(ticket);
    } catch (err) {
        res.status(500).json({ error: err.message });
    }
});

// Update ticket status (Admin/Support)
router.put("/:id", async (req, res) => {
    try {
        const updated = await SupportTicket.findByIdAndUpdate(
            req.params.id,
            { ...req.body, updatedAt: Date.now() },
            { new: true }
        );
        res.json(updated);
    } catch (err) {
        res.status(500).json({ error: err.message });
    }
});

module.exports = router;
