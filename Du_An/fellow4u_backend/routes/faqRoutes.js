const express = require("express");
const router = express.Router();
const FAQ = require("../models/FAQ");

// Get all active FAQs
router.get("/", async (req, res) => {
    try {
        const faqs = await FAQ.find({ isActive: true }).sort({ order: 1 });
        res.json(faqs);
    } catch (err) {
        res.status(500).json({ error: err.message });
    }
});

// Post a new FAQ
router.post("/", async (req, res) => {
    try {
        const faq = new FAQ(req.body);
        await faq.save();
        res.status(201).json(faq);
    } catch (err) {
        res.status(500).json({ error: err.message });
    }
});

module.exports = router;
