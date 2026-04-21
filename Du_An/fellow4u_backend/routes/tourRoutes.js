const express = require("express")
const router = express.Router()
const Tour = require("../models/Tour")

// GET - Get all tours
router.get("/", async (req, res) => {
    try {
        const tours = await Tour.find()
        res.json(tours)
    } catch (err) {
        res.status(500).json(err)
    }
})

// GET - Get featured tours
router.get("/featured", async (req, res) => {
    try {
        const tours = await Tour.find({ is_featured: true })
        res.json(tours)
    } catch (err) {
        res.status(500).json(err)
    }
})

module.exports = router
