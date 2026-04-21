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

const app = express()

app.use(cors({
    origin: "*",
    methods: ["GET", "POST", "PUT", "DELETE", "OPTIONS"],
    allowedHeaders: ["Content-Type", "Authorization"]
}))
app.use(express.json())

mongoose.connect(process.env.MONGO_URI)
    .then(() => console.log("MongoDB Connected"))
    .catch(err => console.log(err))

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

const PORT = process.env.PORT || 5000

app.listen(PORT, () => {
    console.log(`Server running on port ${PORT}`)
})
