const express = require("express")
const router = express.Router()
const Experience = require("../models/Experience")

// GET - Get all experiences, optionally populated with guide
router.get("/", async (req, res) => {
    try {
        const experiences = await Experience.find().populate("guide_id", "name avatar location role")
        res.json(experiences)
    } catch (err) {
        res.status(500).json(err)
    }
})

module.exports = router
