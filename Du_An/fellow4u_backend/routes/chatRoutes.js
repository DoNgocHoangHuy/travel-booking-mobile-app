const express = require("express");
const router = express.Router();
const Chat = require("../models/Chat");
const Message = require("../models/Message");
const User = require("../models/User");

// Get all chats for a user. If no userId, return all chats (for demo).
router.get("/", async (req, res) => {
    try {
        const userId = req.query.userId;
        let chats;
        if (userId) {
            chats = await Chat.find({ participants: userId })
                .populate("participants", "name avatar role")
                .sort({ updatedAt: -1 });
        } else {
            chats = await Chat.find()
                .populate("participants", "name avatar role")
                .sort({ updatedAt: -1 });
        }
        res.json(chats);
    } catch (err) {
        res.status(500).json({ error: err.message });
    }
});

// Get messages for a specific chat
router.get("/:chatId/messages", async (req, res) => {
    try {
        const messages = await Message.find({ chatId: req.params.chatId }).sort({ timestamp: 1 });
        res.json(messages);
    } catch (err) {
        res.status(500).json({ error: err.message });
    }
});

// Send a message
router.post("/:chatId/messages", async (req, res) => {
    try {
        const { senderId, content } = req.body;
        const message = new Message({
            chatId: req.params.chatId,
            senderId,
            content
        });
        await message.save();

        // Update chat's last message
        await Chat.findByIdAndUpdate(req.params.chatId, {
            lastMessage: content,
            updatedAt: Date.now()
        });

        res.status(201).json(message);
    } catch (err) {
        res.status(500).json({ error: err.message });
    }
});

// Create a new chat between two users
router.post("/", async (req, res) => {
    try {
        const { participants, lastMessage } = req.body;
        const chat = new Chat({ participants, lastMessage: lastMessage || "" });
        await chat.save();
        const populated = await Chat.findById(chat._id).populate("participants", "name avatar role");
        res.status(201).json(populated);
    } catch (err) {
        res.status(500).json({ error: err.message });
    }
});

module.exports = router;
