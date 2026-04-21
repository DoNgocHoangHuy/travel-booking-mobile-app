const express = require("express");
const router = express.Router();
const Photo = require("../models/Photo");

// Get photos. If userId provided, filter by user. Otherwise return all (demo).
router.get("/", async (req, res) => {
    try {
        const userId = req.query.userId;
        let photos;
        if (userId) {
            photos = await Photo.find({ userId }).sort({ timestamp: -1 });
        } else {
            photos = await Photo.find().sort({ timestamp: -1 });
        }
        res.json(photos);
    } catch (err) {
        res.status(500).json({ error: err.message });
    }
});

// Upload new photo
router.post("/", async (req, res) => {
    try {
        const { userId, imageUrl, caption } = req.body;
        const photo = new Photo({ userId, imageUrl, caption });
        await photo.save();
        res.status(201).json(photo);
    } catch (err) {
        res.status(500).json({ error: err.message });
    }
});

module.exports = router;
