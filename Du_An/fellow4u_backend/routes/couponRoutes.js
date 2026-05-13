const express = require("express");
const router = express.Router();
const Coupon = require("../models/Coupon");

// Validate and apply a coupon
router.post("/validate", async (req, res) => {
    try {
        const { code } = req.body;
        const coupon = await Coupon.findOne({ code, isActive: true });

        if (!coupon) return res.status(404).json({ message: "Invalid or expired coupon" });
        if (new Date() > coupon.validUntil) return res.status(400).json({ message: "Coupon expired" });
        if (coupon.usedCount >= coupon.usageLimit) return res.status(400).json({ message: "Coupon limit reached" });

        res.json({ valid: true, discountType: coupon.discountType, discountValue: coupon.discountValue });
    } catch (err) {
        res.status(500).json({ error: err.message });
    }
});

// Create a new coupon (Admin)
router.post("/", async (req, res) => {
    try {
        const coupon = new Coupon(req.body);
        await coupon.save();
        res.status(201).json(coupon);
    } catch (err) {
        res.status(500).json({ error: err.message });
    }
});

module.exports = router;
