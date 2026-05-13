const express = require("express")
const router = express.Router()
const Blog = require("../models/Blog")

// GET - Get all blogs / news
router.get("/", async (req, res) => {
    try {
        // Có thể thêm .sort({ createdAt: -1 }) để lấy bài mới nhất lên đầu
        const blogs = await Blog.find().sort({ createdAt: -1 })
        res.json(blogs)
    } catch (err) {
        console.error("Blog fetch error:", err)
        res.status(500).json({ message: "Server error: " + (err.message || "Unknown error") })
    }
})

// POST - Create a new blog
router.post("/", async (req, res) => {
    try {
        // Lấy dữ liệu từ Postman gửi lên (req.body)
        const { title, content, tags, coverImage } = req.body

        // Tạo một instance Blog mới
        const newBlog = new Blog({
            title,
            content,
            tags,
            coverImage
        })

        // Lưu vào database
        const savedBlog = await newBlog.save()
        
        // Trả về dữ liệu vừa lưu với status 201 (Created)
        res.status(201).json(savedBlog)
    } catch (err) {
        console.error("Blog create error:", err)
        res.status(400).json({ message: "Validation/Server error: " + (err.message || "Unknown error") })
    }
})

module.exports = router