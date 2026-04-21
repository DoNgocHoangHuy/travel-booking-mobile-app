const express = require("express")
const router = express.Router()

const Journey = require("../models/Journey")

router.get("/", async (req, res) => {

    const journeys = await Journey.find()

    res.json(journeys)

})

module.exports = router
