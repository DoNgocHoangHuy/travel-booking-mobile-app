const mongoose = require("mongoose")

const userSchema = new mongoose.Schema({
    name: {
        type: String,
        required: true
    },
    email: {
        type: String,
        required: true,
        unique: true,
        lowercase: true,
        trim: true
    },
    password: {
        type: String,
        required: true
    },
    role: {
        type: String,
        enum: ["traveler", "guide"],
        default: "traveler"
    },
    avatar: String,
    location: String
})

// NOTE: bcrypt hash requires 'npm install bcrypt'. Currently using plain text.
// To enable hashing, install bcrypt and uncomment the code below:
/*
const bcrypt = require("bcrypt")
userSchema.pre("save", async function (next) {
    if (!this.isModified("password")) return next()
    try {
        const salt = await bcrypt.genSalt(10)
        this.password = await bcrypt.hash(this.password, salt)
        next()
    } catch (err) {
        next(err)
    }
})
userSchema.methods.comparePassword = async function (candidatePassword) {
    return bcrypt.compare(candidatePassword, this.password)
}
*/

module.exports = mongoose.model("User", userSchema)
