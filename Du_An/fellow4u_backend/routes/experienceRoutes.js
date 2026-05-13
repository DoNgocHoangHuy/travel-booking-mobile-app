const express = require("express")
const router = express.Router()
const Experience = require("../models/Experience")

// GET - Get all experiences, optionally populated with guide
router.get("/", async (req, res) => {
    try {
        const experiences = await Experience.find().populate("guide_id", "name avatar location role")
        res.json(experiences)
    } catch (err) {
        console.error("Experience fetch error:", err)
        res.status(500).json({ message: "Server error: " + (err.message || "Unknown error") })
    }
})

// POST - Create a new experience
router.post("/", async (req, res) => {
    try {
        // Lấy dữ liệu gửi từ Postman body
        const { title, category, duration, price, guide_id } = req.body

        // Tạo một object Experience mới
        const newExperience = new Experience({
            title,
            category,
            duration,
            price,
            guide_id // Có thể có hoặc không tuỳ thuộc vào dữ liệu bạn test
        })

        // Lưu vào database
        const savedExperience = await newExperience.save()
        
        // Trả về kết quả thành công với status 201
        res.status(201).json(savedExperience)
    } catch (err) {
        console.error("Experience create error:", err)
        res.status(400).json({ message: "Validation/Server error: " + (err.message || "Unknown error") })
    }
})

module.exports = router