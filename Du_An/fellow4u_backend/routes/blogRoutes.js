const express = require("express")
const router = express.Router()
const Blog = require("../models/Blog")

// GET - Get all blogs / news
router.get("/", async (req, res) => {
    try {
        const blogs = await Blog.find()
        res.json(blogs)
    } catch (err) {
        res.status(500).json(err)
    }
})

module.exports = router
