const mongoose = require("mongoose");

const reviewSchema = new mongoose.Schema({
    userId: { type: mongoose.Schema.Types.ObjectId, ref: "User" },
    targetId: { type: mongoose.Schema.Types.ObjectId }, // Can be a Tour, Guide, or Attraction
    targetType: { type: String, enum: ["Tour", "Guide", "Attraction"] },
    rating: { type: Number, required: true, min: 1, max: 5 },
    comment: { type: String },
    images: [String],
    createdAt: { type: Date, default: Date.now }
});

module.exports = mongoose.model("Review", reviewSchema);
