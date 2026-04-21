const express = require("express")
const router = express.Router()

const User = require("../models/User")

router.post("/register", async (req, res) => {
    try {
        // Check if email already exists first
        const existing = await User.findOne({ email: req.body.email })
        if (existing) {
            return res.status(400).json({ message: "Email already registered. Please use a different email." })
        }

        const user = new User(req.body)
        await user.save()
        res.json(user)

    } catch (err) {
        console.error("Register error:", err)
        // Return a human-readable error message
        if (err.code === 11000) {
            return res.status(400).json({ message: "Email already registered." })
        }
        res.status(500).json({ message: "Server error: " + (err.message || "Unknown error") })
    }
})

router.post("/login", async (req, res) => {
    try {
        const { email, password } = req.body

        if (!email || !password) {
            return res.status(400).json({ message: "Email and password are required." })
        }

        const user = await User.findOne({ email, password })

        if (!user) {
            return res.status(400).json({ message: "Invalid email or password." })
        }

        res.json(user)
    } catch (err) {
        console.error("Login error:", err)
        res.status(500).json({ message: "Server error: " + (err.message || "Unknown error") })
    }
})

module.exports = router
