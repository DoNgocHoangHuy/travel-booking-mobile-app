const express = require("express")
const router = express.Router()
const Attraction = require("../models/Attraction")

// GET - Search attractions by name
router.get("/", async (req, res) => {
    try {
        const query = req.query.q || ""
        const attractions = await Attraction.find({
            name: { $regex: query, $options: "i" }
        })
        res.json(attractions)
    } catch (err) {
        res.status(500).json(err)
    }
})

module.exports = router
