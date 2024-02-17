const express = require('express');
const mongoose = require('mongoose');
const bcryptjs = require('bcryptjs');
const jwt = require('jsonwebtoken');

const User = require("../models/user");
const auth = require('../middlewares/auth');

const authRouter = express.Router();


authRouter.post('/api/signup',async (req, res) => {
    try {
           // Get data from client
    const { name, email, password } = req.body;
    const user = await  User.findOne({email});
    if(user){
        return res.status(400).json({msg: "User with same email already exists"})
    }
    
    const hashedPassword = await bcryptjs.hash(password, 8)
    let newUser = new User({
       email,
       password: hashedPassword,
       name    
    })
    newUser = await newUser.save();
    res.json(newUser); 
    } catch (error) {
       res.status(500).json({error: error.message}); 
    }

    //Post that data to database

    // return that data
})

authRouter.post('/api/signin',async (req, res) => {
    try {
           // Get data from client
    const { email, password } = req.body;
    const user = await  User.findOne({email});
    if(!user){
        return res.status(400).json({msg: "User not found"})
    }
    
    const isMatch = await bcryptjs.compare(password, user.password);
    if(!isMatch){
        return res.status(400).json({msg: "Invalid credentials"})

    }
    const token =  jwt.sign({id: user._id},"passwordKey")
    res.json({token, ...user._doc}); 
    } catch (error) {
       res.status(500).json({error: error.message}); 
    }
})


authRouter.get('/api/checkToken',async (req, res) => {
    try {
           // Get data from client
    const token = req.header('Authorization');
    if(!token) {
        return res.json(false);
    }
    const isVerified =   jwt.verify(token,"passwordKey")

 if(!isVerified) {
        return res.json(false);
    }

    const user = await  User.findById(isVerified.id);
    if(!user){
        return res.json(false);

    }
    return res.json(true);

    } catch (error) {
       res.status(500).json({error: error.message}); 
    }
})

authRouter.get('/api/user', auth,  async (req, res) => {
    try {
           // Get data from client

    const user = await  User.findById(req.user);
    if(!user){
        return res.status(400).json({msg: "User not found"})
    }
  
    return res.json({...user._doc, token: req.token});

    } catch (error) {
       res.status(500).json({error: error.message}); 
    }
})
module.exports = authRouter;