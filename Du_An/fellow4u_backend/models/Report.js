const mongoose = require("mongoose");

const reportSchema = new mongoose.Schema({
    reporterId: { type: mongoose.Schema.Types.ObjectId, ref: "User", required: true },
    targetId: { type: mongoose.Schema.Types.ObjectId, required: true },
    targetType: { type: String, enum: ["User", "Tour", "Review"], required: true },
    reason: { type: String, required: true },
    description: { type: String },
    status: { type: String, enum: ["Pending", "Reviewed", "Action Taken", "Dismissed"], default: "Pending" },
    createdAt: { type: Date, default: Date.now }
});

module.exports = mongoose.model("Report", reportSchema);