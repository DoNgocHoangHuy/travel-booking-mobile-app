const express = require("express")
const router = express.Router()
const Journey = require("../models/Journey")
const User = require("../models/User")

// GET all journeys
router.get("/", async (req, res) => {
    try {
        const journeys = await Journey.find()
        res.json(journeys)
    } catch (err) {
        console.error("Journey fetch error:", err)
        res.status(500).json({ message: "Server error: " + (err.message || "Unknown error") })
    }
})

// POST create journey (protected)
router.post("/", async (req, res) => {
    try {
        const authHeader = req.headers['authorization'];
        if (!authHeader || !authHeader.startsWith('Bearer ')) {
            return res.status(401).json({ message: 'No token provided' });
        }

        const token = authHeader.substring(7); // Remove 'Bearer '
        const user = await User.findById(token);

        if (!user) {
            return res.status(401).json({ message: 'Invalid token' });
        }

        const journeyData = {
            ...req.body,
            userId: user._id
        };

        const journey = new Journey(journeyData);
        await journey.save();

        res.status(201).json(journey);
    } catch (err) {
        console.error("Journey create error:", err)
        res.status(500).json({ message: "Server error: " + (err.message || "Unknown error") })
    }
})

module.exports = router

