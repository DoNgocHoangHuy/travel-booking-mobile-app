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
        console.error("Attraction search error:", err)
        res.status(500).json({ message: "Server error: " + (err.message || "Unknown error") })
    }
})

// POST - Create a new attraction
router.post("/", async (req, res) => {
    try {
        // Lấy dữ liệu bạn gửi từ Postman body
        const { name, address, description } = req.body

        // Tạo một object Attraction mới
        const newAttraction = new Attraction({
            name,
            address,
            description
        })

        // Lưu vào database
        const savedAttraction = await newAttraction.save()
        
        // Trả về data kèm status 201 Created
        res.status(201).json(savedAttraction)
    } catch (err) {
        console.error("Attraction create error:", err)
        res.status(400).json({ message: "Validation/Server error: " + (err.message || "Unknown error") })
    }
})

module.exports = router