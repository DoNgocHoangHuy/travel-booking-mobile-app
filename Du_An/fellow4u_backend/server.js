const express = require("express")
const mongoose = require("mongoose")
const cors = require("cors")
require("dotenv").config()

const authRoutes = require("./routes/authRoutes")
const journeyRoutes = require("./routes/journeyRoutes")
const bookingRoutes = require("./routes/bookingRoutes")
const attractionRoutes = require("./routes/attractionRoutes")
const experienceRoutes = require("./routes/experienceRoutes")
const tourRoutes = require("./routes/tourRoutes")
const blogRoutes = require("./routes/blogRoutes")
const userRoutes = require("./routes/userRoutes")
const chatRoutes = require("./routes/chatRoutes")
const notificationRoutes = require("./routes/notificationRoutes")
const photoRoutes = require("./routes/photoRoutes")
const searchRoutes = require("./routes/searchRoutes")

const reviewRoutes = require("./routes/reviewRoutes")
const paymentRoutes = require("./routes/paymentRoutes")
const favoriteRoutes = require("./routes/favoriteRoutes")
const couponRoutes = require("./routes/couponRoutes")
const supportTicketRoutes = require("./routes/supportTicketRoutes")
const guideProfileRoutes = require("./routes/guideProfileRoutes")
const faqRoutes = require("./routes/faqRoutes")
const reportRoutes = require("./routes/reportRoutes")

const app = express()

app.use(cors({
    origin: "*",
    methods: ["GET", "POST", "PUT", "DELETE", "OPTIONS"],
    allowedHeaders: ["Content-Type", "Authorization"]
}))
app.use(express.json())

// Health check endpoint
app.get("/health", (req, res) => {
    const dbState = mongoose.connection.readyState;
    const dbStatus = dbState === 1 ? "connected" : "disconnected";
    res.json({
        status: "ok",
        server: "running",
        database: dbStatus,
        timestamp: new Date().toISOString()
    })
})

// MongoDB connection
const MONGO_URI = process.env.MONGO_URI || "mongodb://localhost:27017/fellow4u";

mongoose.connect(MONGO_URI)
    .then(() => console.log("MongoDB Connected"))
    .catch(err => {
        console.error("MongoDB Connection Error:", err.message);
        console.log("Server will continue running without database. Some endpoints may fail.");
    })

app.use("/api/auth", authRoutes)
app.use("/api/journeys", journeyRoutes)
app.use("/api/bookings", bookingRoutes)
app.use("/api/attractions", attractionRoutes)
app.use("/api/experiences", experienceRoutes)
app.use("/api/tours", tourRoutes)
app.use("/api/blogs", blogRoutes)
app.use("/api/users", userRoutes)
app.use("/api/chats", chatRoutes)
app.use("/api/notifications", notificationRoutes)
app.use("/api/photos", photoRoutes)
app.use("/api/search", searchRoutes)

app.use("/api/reviews", reviewRoutes)
app.use("/api/payments", paymentRoutes)
app.use("/api/favorites", favoriteRoutes)
app.use("/api/coupons", couponRoutes)
app.use("/api/tickets", supportTicketRoutes)
app.use("/api/guides", guideProfileRoutes)
app.use("/api/faqs", faqRoutes)
app.use("/api/reports", reportRoutes)

const PORT = process.env.PORT || 5000

// Listen on 0.0.0.0 so the server is reachable from Android emulator and physical devices
app.listen(PORT, "0.0.0.0", () => {
    console.log(`Server running on http://0.0.0.0:${PORT}`)
    console.log(`Health check available at: http://localhost:${PORT}/health`)
})

