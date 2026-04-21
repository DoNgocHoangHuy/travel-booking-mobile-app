const mongoose = require("mongoose")

const attractionSchema = new mongoose.Schema({
    name: String,
    city: String,
    description: String,
    image_url: String,
})

module.exports = mongoose.model("Attraction", attractionSchema)
