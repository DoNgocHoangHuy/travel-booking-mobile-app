const mongoose = require("mongoose")

const journeySchema = new mongoose.Schema({

    title: String,

    location: String,

    price: Number,

    duration: String,

    image_url: String,

    likes: Number,

    date: Date

})

module.exports = mongoose.model("Journey", journeySchema)
