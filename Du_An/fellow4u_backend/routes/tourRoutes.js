const express = require("express")
const router = express.Router()
const Tour = require("../models/Tour")

// GET - Get all tours
router.get("/", async (req, res) => {
    try {
        const tours = await Tour.find()
        res.json(tours)
    } catch (err) {
        console.error("Tour fetch error:", err)
        res.status(500).json({ message: "Server error: " + (err.message || "Unknown error") })
    }
})

// GET - Get featured tours
router.get("/featured", async (req, res) => {
    try {
        const tours = await Tour.find({ is_featured: true })
        res.json(tours)
    } catch (err) {
        console.error("Featured tour fetch error:", err)
        res.status(500).json({ message: "Server error: " + (err.message || "Unknown error") })
    }
})

module.exports = router

// POST - Create new tour
router.post("/", async (req, res) => {
    try {
        const {
            title,
            location,
            price,
            image_url,
            duration,
            date,
            likes,
            is_featured
        } = req.body;

        // Validate đơn giản
        if (!title) {
            return res.status(400).json({ message: "Title is required" });
        }

        const newTour = new Tour({
            title,
            location,
            price,
            image_url,
            duration,
            date,
            likes,
            is_featured
        });

        const savedTour = await newTour.save();

        res.status(201).json({
            message: "Tour created successfully",
            data: savedTour
        });

    } catch (err) {
        console.error("Create tour error:", err);
        res.status(500).json({ message: "Server error: " + err.message });
    }
});