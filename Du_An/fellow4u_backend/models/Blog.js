const mongoose = require("mongoose")

const blogSchema = new mongoose.Schema({
    title: { type: String, required: true },
    date: String,
    image_url: String,
    description: String
})

module.exports = mongoose.model("Blog", blogSchema)
