const mongoose = require("mongoose")

const tourSchema = new mongoose.Schema({
    title: { type: String, required: true },
    location: String,
    price: String,
    image_url: String,
    duration: String,
    date: String,
    likes: { type: Number, default: 0 },
    is_featured: { type: Boolean, default: false }
})

module.exports = mongoose.model("Tour", tourSchema)
