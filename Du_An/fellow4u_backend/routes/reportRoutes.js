const express = require("express");
const router = express.Router();
const Report = require("../models/Report");

// GET: Lấy toàn bộ báo cáo
router.get("/", async (req, res) => {
    try {
        const data = await Report.find().sort({ createdAt: -1 });
        res.status(200).json(data);
    } catch (err) {
        res.status(500).json({ error: err.message });
    }
});

// POST: Tạo báo cáo mới
router.post("/", async (req, res) => {
    try {
        const newReport = new Report(req.body);
        const saved = await newReport.save();
        res.status(201).json(saved);
    } catch (err) {
        res.status(400).json({ error: err.message });
    }
});

module.exports = router; // CỰC KỲ QUAN TRỌNG