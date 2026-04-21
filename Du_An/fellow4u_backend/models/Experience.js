const mongoose = require("mongoose")

const experienceSchema = new mongoose.Schema({

    title: String,

    guide_id: {
        type: mongoose.Schema.Types.ObjectId,
        ref: "User"
    },

    duration: String,

    location: String,

    image_url: String

})

module.exports = mongoose.model("Experience", experienceSchema)
