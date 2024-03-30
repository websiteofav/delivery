const express = require('express');
const mongoose = require('mongoose');
const adminRouter = require('./routes/admin');


const authRouter = require('./routes/auth')
const productRouter = require('./routes/product');
const userRouter = require('./routes/user');

const PORT = process.env.PORT || 3000;
const DB = "mongodb+srv://avinash:avinash@cluster0.n3fkygf.mongodb.net/?retryWrites=true&w=majority";

const app = express();

app.use(express.json());
app.use(authRouter);
app.use(adminRouter);
app.use(productRouter);
app.use(userRouter);



app.listen(PORT, () => {
    console.log(`Connected at ${PORT}`)
})

mongoose.connect(DB).then(() => {
    console.log("Connection to mongodb successful")
}).catch(err => {
    console.log(err)
});

