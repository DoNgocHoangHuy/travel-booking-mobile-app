const express = require("express")
const router = express.Router()
const User = require("../models/User")

// GET - Get all users
router.get("/", async (req, res) => {
    try {
        const users = await User.find()
        res.json(users)
    } catch (err) {
        res.status(500).json(err)
    }
})

// GET - Get users by role (e.g., ?role=guide)
router.get("/role/:role", async (req, res) => {
    try {
        const users = await User.find({ role: req.params.role })
        res.json(users)
    } catch (err) {
        res.status(500).json(err)
    }
})

// GET - Get single user by ID
router.get("/:id", async (req, res) => {
    try {
        const user = await User.findById(req.params.id);
        if (!user) return res.status(404).json({ message: "User not found" });
        res.json(user);
    } catch (err) {
        res.status(500).json(err);
    }
});

// PUT - Update User Profile
router.put("/profile", async (req, res) => {
    try {
        const userId = req.body.userId || "69e735daecc54c26016bb012";
        const { name, email, location, about } = req.body;
        const updatedUser = await User.findByIdAndUpdate(userId, { name, email, location, about }, { new: true });
        res.json(updatedUser);
    } catch (err) {
        res.status(500).json({ error: err.message });
    }
});

// PUT - Update User Password
router.put("/password", async (req, res) => {
    try {
        const userId = req.body.userId || "69e735daecc54c26016bb012";
        const { password } = req.body; // In real life, verify old password. We bypass to save time and simulate.
        const updatedUser = await User.findByIdAndUpdate(userId, { password }, { new: true });
        res.json({ message: "Password updated successfully" });
    } catch (err) {
        res.status(500).json({ error: err.message });
    }
});

module.exports = router;
