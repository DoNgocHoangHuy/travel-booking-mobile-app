require("dotenv").config()
const mongoose = require("mongoose")

const Journey = require("./models/Journey")
const User = require("./models/User")
const Experience = require("./models/Experience")
const Tour = require("./models/Tour")
const Blog = require("./models/Blog")
const Attraction = require("./models/Attraction")
const Chat = require("./models/Chat")
const Message = require("./models/Message")
const Notification = require("./models/Notification")
const Photo = require("./models/Photo")

const seedData = async () => {
    try {
        await mongoose.connect(process.env.MONGO_URI)
        console.log("Connected to MongoDB -> Seeding Data")

        await Journey.deleteMany({})
        await User.deleteMany({})
        await Experience.deleteMany({})
        await Tour.deleteMany({})
        await Blog.deleteMany({})
        await Attraction.deleteMany({})
        await Chat.deleteMany({})
        await Message.deleteMany({})
        await Notification.deleteMany({})
        await Photo.deleteMany({})

        // Create Users (Guides)
        const tTran = new User({ _id: new mongoose.Types.ObjectId("69e735daecc54c26016bb012"), name: "Tuan Tran", email: "tuan@guide.com", password: "123", role: "guide", location: "Danang, Vietnam", avatar: "https://images.unsplash.com/photo-1539571696357-5a69c17a67c6?w=400&q=80" })
        const emmy = new User({ name: "Emmy", email: "emmy@guide.com", password: "123", role: "guide", location: "Hanoi, Vietnam", avatar: "https://images.unsplash.com/photo-1544005313-94ddf0286df2?w=400&q=80" })
        const lHana = new User({ name: "Linh Hana", email: "linh@guide.com", password: "123", role: "guide", location: "Danang, Vietnam", avatar: "https://images.unsplash.com/photo-1517841905240-472988babdf9?w=400&q=80" })
        const kho = new User({ name: "Khai Ho", email: "khai@guide.com", password: "123", role: "guide", location: "Ho Chi Minh, Vietnam", avatar: "https://images.unsplash.com/photo-1531427186611-ecfd6d936c79?w=400&q=80" })
        await Promise.all([tTran.save(), emmy.save(), lHana.save(), kho.save()])

        // Create Journeys
        const journeys = [
            { title: "A memory in Danang", location: "Danang, Vietnam", date: "Jan 20, 2020", likes: 234, image_url: "https://images.unsplash.com/photo-1559592413-7cec4d0cae2b?w=800&q=80", price: "400.00", duration: "3 days" },
            { title: "Sapa in spring", location: "Sapa, Vietnam", date: "Jan 20, 2020", likes: 512, image_url: "https://images.unsplash.com/photo-1555921015-5532091f6026?w=800&q=80", price: "350.00", duration: "4 days" },
            { title: "Hoi An Ancient Town", location: "Quang Nam, Vietnam", date: "Feb 05, 2020", likes: 890, image_url: "https://images.unsplash.com/photo-1518548419970-58e3b4079ab2?w=800&q=80", price: "250.00", duration: "2 days" }
        ]
        await Journey.insertMany(journeys)

        // Create Experiences
        const experiences = [
            { title: "2 Hour Bicycle Tour exploring Hoian", location: "Hoian, Vietnam", image_url: "https://images.unsplash.com/photo-1471506480208-91b3a4cc78be?w=400&q=80", duration: "2 hours", guide_id: tTran._id },
            { title: "1 day at Ba Na hill", location: "Bana, Vietnam", image_url: "https://images.unsplash.com/photo-1522204523234-8729aa6e3d5f?w=400&q=80", duration: "1 day", guide_id: lHana._id },
            { title: "My Son Sanctuary Tour", location: "Quang Nam, Vietnam", image_url: "https://images.unsplash.com/photo-1540541338287-41700207dee6?w=400&q=80", duration: "4 hours", guide_id: kho._id }
        ]
        await Experience.insertMany(experiences)

        // Create Tours
        const tours = [
            { title: "Da Nang - Ba Na - Hoi An", location: "Danang", price: "400.00", image_url: "https://images.unsplash.com/photo-1559592413-7cec4d0cae2b?w=800&q=80", duration: "3 days", date: "Jan 30, 2020", likes: 1247, is_featured: true },
            { title: "Melbourne - Sydney", location: "Australia", price: "600.00", image_url: "https://images.unsplash.com/photo-1583417319070-4a69db38a482?w=800&q=80", duration: "5 days", date: "Mar 10, 2020", likes: 890, is_featured: true },
            { title: "Hanoi - Ha Long Bay", location: "Vietnam", price: "300.00", image_url: "https://images.unsplash.com/photo-1555921015-5532091f6026?w=800&q=80", duration: "2 days", date: "Feb 14, 2020", likes: 300, is_featured: true }
        ]
        await Tour.insertMany(tours)

        // Create Blogs
        const blogs = [
            { title: "New Destination in Danang City", date: "Feb 5, 2020", image_url: "https://images.unsplash.com/photo-1559592413-7cec4d0cae2b?w=800&q=80", description: "Discover the amazing new sights in Danang." },
            { title: "$1 Flight Ticket", date: "Feb 5, 2020", image_url: "https://images.unsplash.com/photo-1583417319070-4a69db38a482?w=800&q=80", description: "Learn how to get super cheap flight tickets." },
            { title: "Visit Korea in this Tet Holiday", date: "Jan 26, 2020", image_url: "https://images.unsplash.com/photo-1555921015-5532091f6026?w=800&q=80", description: "Korea is beautiful in Tet holiday." }
        ]
        await Blog.insertMany(blogs)

        // Create Attractions
        const attractions = [
            { name: "Ba Na Hills", city: "Danang", description: "Amusement park", image_url: "https://images.unsplash.com/photo-1559592413-7cec4d0cae2b?w=400&q=80" },
            { name: "Hoan Kiem Lake", city: "Hanoi", description: "Historic lake", image_url: "https://images.unsplash.com/photo-1544005313-94ddf0286df2?w=400&q=80" },
            { name: "My Khe Beach", city: "Danang", description: "Beautiful beach", image_url: "https://images.unsplash.com/photo-1518548419970-58e3b4079ab2?w=400&q=80" },
            { name: "Ben Thanh Market", city: "Ho Chi Minh", description: "Famous market", image_url: "https://images.unsplash.com/photo-1531427186611-ecfd6d936c79?w=400&q=80" }
        ]
        await Attraction.insertMany(attractions)

        console.log("Database Seeded Core Models... Seeding Secondary Models")

        // Create Chat and Message
        const chat1 = new Chat({ participants: [tTran._id, emmy._id], lastMessage: "Hello, lets go to Danang together!" })
        await chat1.save()

        const msg1 = new Message({ chatId: chat1._id, senderId: tTran._id, content: "Hello, lets go to Danang together!" })
        await msg1.save()

        // Create Notifications
        const notifications = [
            { userId: tTran._id, title: "Payment Successfully", message: "Your booking for Sapa has been confirmed.", type: "payment" },
            { userId: tTran._id, title: "New Message", message: "Emmy sent you a message.", type: "chat" }
        ]
        await Notification.insertMany(notifications)

        // Create Photos
        const photos = [
            { userId: tTran._id, imageUrl: "https://images.unsplash.com/photo-1559592413-7cec4d0cae2b?w=400&q=80", caption: "Beautiful Danang!", likes: 12 },
            { userId: emmy._id, imageUrl: "https://images.unsplash.com/photo-1544005313-94ddf0286df2?w=400&q=80", caption: "Me in Hanoi.", likes: 45 }
        ]
        await Photo.insertMany(photos)

        console.log("Database Seeded Successfully!")
        process.exit()

    } catch (error) {
        console.error("Seeding Error: ", error)
        process.exit(1)
    }
}

seedData();
