const express = require("express")
const router = express.Router()
const User = require("../models/User")

// Simple email regex validation (no external dependency)
function isValidEmail(email) {
    if (!email || typeof email !== "string") return false
    const regex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/
    return regex.test(email.trim())
}

function maskEmail(email) {
    const e = (email || "").toString().trim()
    const [user, domain] = e.split("@");
    if (!user || !domain) return "[invalid-email]"
    const head = user.slice(0, 2)
    return `${head}${"*".repeat(Math.max(0, user.length - 2))}@${domain}`
}

function getBearerToken(req) {
    const authHeader = req.headers["authorization"]
    if (!authHeader || !authHeader.startsWith("Bearer ")) return null
    return authHeader.substring(7)
}

router.post("/register", async (req, res) => {
    try {
        const { name, email, password } = req.body

        if (!name || !email || !password) {
            return res.status(400).json({ message: "Name, email and password are required." })
        }

        const trimmedEmail = email.trim()
        if (!isValidEmail(trimmedEmail)) {
            return res.status(400).json({ message: "Invalid email format." })
        }

        const normalizedEmail = trimmedEmail.toLowerCase()

        if (typeof password !== "string" || password.length < 6) {
            return res.status(400).json({ message: "Password must be at least 6 characters." })
        }

        // Check if email already exists
        const existing = await User.findOne({ email: normalizedEmail })
        if (existing) {
            return res.status(400).json({ message: "Email already registered. Please use a different email." })
        }

        // Save with plain password (bcrypt requires npm install)
        const user = new User({ name: name.trim(), email: normalizedEmail, password })
        await user.save()

        const userResponse = user.toObject()
        delete userResponse.password
        userResponse.token = user._id.toString()
        res.status(201).json(userResponse)

    } catch (err) {
        console.error("Register error:", err)
        if (err.code === 11000) {
            return res.status(400).json({ message: "Email already registered." })
        }
        res.status(500).json({ message: "Server error: " + (err.message || "Unknown error") })
    }
})

router.post("/login", async (req, res) => {
    try {
        const { email, password } = req.body

        if (!email || password === undefined || password === null) {
            return res.status(400).json({ message: "Email and password are required." })
        }

        if (!isValidEmail(email)) {
            return res.status(400).json({ message: "Invalid email format." })
        }

        if (typeof password !== "string" || password.length === 0) {
            return res.status(400).json({ message: "Password is required." })
        }

        const normalizedEmail = email.trim().toLowerCase()

        console.log(`[AUTH] /login email=${maskEmail(normalizedEmail)} passwordLen=${password.length}`)

        // Plain text comparison (no bcrypt hash)
        const user = await User.findOne({ email: normalizedEmail })

        if (!user) {
            console.log(`[AUTH] login fail: user not found email=${maskEmail(normalizedEmail)}`)
            return res.status(400).json({ message: "Invalid email or password." })
        }

        const ok = user.password === password
        console.log(`[AUTH] login userFound=${!!user} passwordMatch=${ok}`)

        if (!ok) {
            return res.status(400).json({ message: "Invalid email or password." })
        }

        const userResponse = user.toObject()
        delete userResponse.password
        userResponse.token = user._id.toString()
        res.json(userResponse)
    } catch (err) {
        console.error("Login error:", err)
        res.status(500).json({ message: "Server error: " + (err.message || "Unknown error") })
    }
})

// Debug endpoint: check token -> returns current user
router.get("/me", async (req, res) => {
    try {
        const token = getBearerToken(req)
        if (!token) {
            return res.status(401).json({ message: "No token provided" })
        }

        const user = await User.findById(token)
        if (!user) {
            return res.status(401).json({ message: "Invalid token" })
        }

        const userResponse = user.toObject()
        delete userResponse.password
        res.json(userResponse)
    } catch (err) {
        console.error("/me error:", err)
        res.status(500).json({ message: "Server error: " + (err.message || "Unknown error") })
    }
})

module.exports = router


