const mongoose = require("mongoose")

const bookingSchema = new mongoose.Schema({
    traveler_id: { type: mongoose.Schema.Types.ObjectId, ref: "User" },
    guide_id: { type: mongoose.Schema.Types.ObjectId, ref: "User" },
    title: { type: String, default: "New Trip" },
    city: String,
    date: String,
    time_from: String,
    time_to: String,
    num_travelers: { type: Number, default: 1 },
    fee: { type: String, default: "0" },
    language: { type: String, default: "" },
    attractions: [String],
    status: { type: String, default: "pending" }, // pending, confirmed, completed, cancelled
    paid: { type: Boolean, default: false },
    created_at: { type: Date, default: Date.now }
})

module.exports = mongoose.model("Booking", bookingSchema)
