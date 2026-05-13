const mongoose = require("mongoose");

const guideProfileSchema = new mongoose.Schema({
    userId: { type: mongoose.Schema.Types.ObjectId, ref: "User", required: true, unique: true },
    bio: { type: String, required: true },
    languages: [String],
    hourlyRate: { type: Number, required: true },
    rating: { type: Number, default: 0 },
    reviewsCount: { type: Number, default: 0 },
    isVerified: { type: Boolean, default: false },
    activeCity: { type: String },
    createdAt: { type: Date, default: Date.now }
});

module.exports = mongoose.model("GuideProfile", guideProfileSchema);
