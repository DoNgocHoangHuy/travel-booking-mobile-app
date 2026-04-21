const express = require("express")
const router = express.Router()
const Booking = require("../models/Booking")

// POST - Create a new booking (trip)
router.post("/", async (req, res) => {
    try {
        const booking = new Booking(req.body)
        await booking.save()
        res.status(201).json(booking)
    } catch (err) {
        res.status(500).json({ error: err.message })
    }
})

// GET - Get all bookings, optionally filter by traveler_id
router.get("/", async (req, res) => {
    try {
        const travelerId = req.query.travelerId;
        let bookings;
        if (travelerId) {
            bookings = await Booking.find({ traveler_id: travelerId })
                .populate("guide_id", "name avatar")
                .sort({ created_at: -1 });
        } else {
            bookings = await Booking.find()
                .populate("guide_id", "name avatar")
                .sort({ created_at: -1 });
        }
        res.json(bookings)
    } catch (err) {
        res.status(500).json({ error: err.message })
    }
})

// PUT - Update booking status (pay, confirm, cancel)
router.put("/:id", async (req, res) => {
    try {
        const updated = await Booking.findByIdAndUpdate(req.params.id, req.body, { new: true });
        if (!updated) return res.status(404).json({ message: "Booking not found" });
        res.json(updated);
    } catch (err) {
        res.status(500).json({ error: err.message })
    }
})

module.exports = router
