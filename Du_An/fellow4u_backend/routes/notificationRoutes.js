const express = require("express");
const router = express.Router();
const Notification = require("../models/Notification");

// Get notifications for user. If no userId, return all (for demo).
router.get("/", async (req, res) => {
    try {
        const userId = req.query.userId;
        let notifications;
        if (userId) {
            notifications = await Notification.find({ userId }).sort({ timestamp: -1 });
        } else {
            notifications = await Notification.find().sort({ timestamp: -1 });
        }
        res.json(notifications);
    } catch (err) {
        res.status(500).json({ error: err.message });
    }
});

// Create a notification
router.post("/", async (req, res) => {
    try {
        const notif = new Notification(req.body);
        await notif.save();
        res.status(201).json(notif);
    } catch (err) {
        res.status(500).json({ error: err.message });
    }
});

// Mark as read
router.put("/:id/read", async (req, res) => {
    try {
        const notif = await Notification.findByIdAndUpdate(req.params.id, { isRead: true }, { new: true });
        res.json(notif);
    } catch (err) {
        res.status(500).json({ error: err.message });
    }
});

module.exports = router;
