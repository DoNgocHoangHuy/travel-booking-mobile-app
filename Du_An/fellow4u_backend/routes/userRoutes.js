const express = require("express")
const router = express.Router()
const mongoose = require("mongoose")
const User = require("../models/User")

// GET - Get all users (exclude passwords)
router.get("/", async (req, res) => {
    try {
        const users = await User.find().select("-password")
        res.json(users)
    } catch (err) {
        res.status(500).json({ message: "Server error: " + (err.message || "Unknown error") })
    }
})

// GET - Get users by role (e.g., /role/guide)
router.get("/role/:role", async (req, res) => {
    try {
        const users = await User.find({ role: req.params.role }).select("-password")
        res.json(users)
    } catch (err) {
        res.status(500).json({ message: "Server error: " + (err.message || "Unknown error") })
    }
})

// GET - Get single user by ID
router.get("/:id", async (req, res) => {
    try {
        if (!mongoose.Types.ObjectId.isValid(req.params.id)) {
            return res.status(400).json({ message: "Invalid user ID format." })
        }
        const user = await User.findById(req.params.id).select("-password")
        if (!user) return res.status(404).json({ message: "User not found" })
        res.json(user)
    } catch (err) {
        res.status(500).json({ message: "Server error: " + (err.message || "Unknown error") })
    }
})

// PUT - Update User Profile
router.put("/profile", async (req, res) => {
    try {
        const userId = req.body.userId || "69e735daecc54c26016bb012"
        if (!mongoose.Types.ObjectId.isValid(userId)) {
            return res.status(400).json({ message: "Invalid user ID format." })
        }
        const { name, email, location, about } = req.body
        const updatedUser = await User.findByIdAndUpdate(
            userId,
            { name, email, location, about },
            { new: true, runValidators: true }
        ).select("-password")
        if (!updatedUser) return res.status(404).json({ message: "User not found" })
        res.json(updatedUser)
    } catch (err) {
        res.status(500).json({ message: "Server error: " + (err.message || "Unknown error") })
    }
})

// PUT - Update User Password
router.put("/password", async (req, res) => {
    try {
        const userId = req.body.userId || "69e735daecc54c26016bb012"
        if (!mongoose.Types.ObjectId.isValid(userId)) {
            return res.status(400).json({ message: "Invalid user ID format." })
        }
        const { password } = req.body
        if (!password || password.length < 6) {
            return res.status(400).json({ message: "Password must be at least 6 characters." })
        }
        const user = await User.findById(userId)
        if (!user) return res.status(404).json({ message: "User not found" })

        user.password = password
        await user.save()
        res.json({ message: "Password updated successfully" })
    } catch (err) {
        res.status(500).json({ message: "Server error: " + (err.message || "Unknown error") })
    }
})

module.exports = router
