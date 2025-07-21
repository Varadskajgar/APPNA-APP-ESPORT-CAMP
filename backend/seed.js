const mongoose = require('mongoose');
const User = require('./models/User');
require('dotenv').config();

mongoose.connect(process.env.MONGODB_URI, { useNewUrlParser: true, useUnifiedTopology: true })
  .then(async () => {
    let user = await User.findOne({ email: 'admin1@gmail.com' });
    if (!user) {
      user = new User({
        email: 'admin1@gmail.com',
        username: 'Admin',
        passwordHash: 'adminpassword', // Replace with hashed password in production
        isAdmin: true
      });
      await user.save();
      console.log('Admin user created.');
    } else {
      user.isAdmin = true;
      await user.save();
      console.log('Admin user updated to admin.');
    }
    mongoose.disconnect();
  })
  .catch(err => {
    console.error(err);
    mongoose.disconnect();
  }); 