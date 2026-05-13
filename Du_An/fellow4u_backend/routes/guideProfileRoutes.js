const express = require("express");
const router = express.Router();
const GuideProfile = require("../models/GuideProfile");

// Get all verified guides in a city
router.get("/", async (req, res) => {
    try {
        const { city } = req.query;

        const filter = {};
        if (city) {
            filter.activeCity = { $regex: city, $options: "i" };
        }

        filter.isVerified = true;

        const guides = await GuideProfile.find(filter)
            .populate("userId", "name avatar");

        res.json(guides);
    } catch (err) {
        res.status(500).json({ error: err.message });
    }
});

// Create or update guide profile
router.post("/", async (req, res) => {
    try {
        const { userId } = req.body;
        let profile = await GuideProfile.findOne({ userId });

        if (profile) {
            profile = await GuideProfile.findByIdAndUpdate(profile._id, req.body, { new: true });
        } else {
            profile = new GuideProfile(req.body);
            await profile.save();
        }
        res.status(201).json(profile);
    } catch (err) {
        res.status(500).json({ error: err.message });
    }
});

module.exports = router;
