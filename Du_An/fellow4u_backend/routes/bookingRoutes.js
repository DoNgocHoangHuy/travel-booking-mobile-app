const express = require("express")
const router = express.Router()
const mongoose = require("mongoose")
const Booking = require("../models/Booking")

// POST - Create a new booking (trip)
router.post("/", async (req, res) => {
    try {
        const booking = new Booking(req.body)
        await booking.save()
        res.status(201).json(booking)
    } catch (err) {
        console.error("Booking create error:", err)
        res.status(500).json({ message: "Server error: " + (err.message || "Unknown error") })
    }
})

// GET - Get all bookings, optionally filter by traveler_id
router.get("/", async (req, res) => {
    try {
        const travelerId = req.query.travelerId
        let bookings
        if (travelerId) {
            if (!mongoose.Types.ObjectId.isValid(travelerId)) {
                return res.status(400).json({ message: "Invalid traveler ID format." })
            }
            bookings = await Booking.find({ traveler_id: travelerId })
                .populate("guide_id", "name avatar")
                .sort({ created_at: -1 })
        } else {
            bookings = await Booking.find()
                .populate("guide_id", "name avatar")
                .sort({ created_at: -1 })
        }
        res.json(bookings)
    } catch (err) {
        console.error("Booking fetch error:", err)
        res.status(500).json({ message: "Server error: " + (err.message || "Unknown error") })
    }
})

// PUT - Update booking status (pay, confirm, cancel)
router.put("/:id", async (req, res) => {
    try {
        if (!mongoose.Types.ObjectId.isValid(req.params.id)) {
            return res.status(400).json({ message: "Invalid booking ID format." })
        }
        const updated = await Booking.findByIdAndUpdate(req.params.id, req.body, { new: true })
        if (!updated) return res.status(404).json({ message: "Booking not found" })
        res.json(updated)
    } catch (err) {
        console.error("Booking update error:", err)
        res.status(500).json({ message: "Server error: " + (err.message || "Unknown error") })
    }
})

// DELETE - Delete a booking
router.delete("/:id", async (req, res) => {
    try {
        if (!mongoose.Types.ObjectId.isValid(req.params.id)) {
            return res.status(400).json({ message: "Invalid booking ID format." })
        }
        const deleted = await Booking.findByIdAndDelete(req.params.id)
        if (!deleted) return res.status(404).json({ message: "Booking not found" })
        res.json({ message: "Booking deleted successfully" })
    } catch (err) {
        console.error("Booking delete error:", err)
        res.status(500).json({ message: "Server error: " + (err.message || "Unknown error") })
    }
})

module.exports = router

