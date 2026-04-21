const express = require("express");
const router = express.Router();
const Tour = require("../models/Tour");
const Experience = require("../models/Experience");
const User = require("../models/User");

// Unified Search
router.get("/", async (req, res) => {
    try {
        const query = req.query.q || "";
        const regex = new RegExp(query, "i"); // Case-insensitive matching

        const [tours, experiences, guides] = await Promise.all([
            Tour.find({ $or: [{ title: regex }, { location: regex }] }),
            Experience.find({ $or: [{ title: regex }, { location: regex }] }),
            User.find({ role: "guide", $or: [{ name: regex }, { location: regex }] })
        ]);

        res.json({
            tours,
            experiences,
            guides
        });
    } catch (err) {
        res.status(500).json({ error: err.message });
    }
});

module.exports = router;
