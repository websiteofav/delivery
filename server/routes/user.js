const express = require('express');
const userRouter = express.Router();
const auth = require("../middlewares/auth")
const {Product} = require('../models/product');
const User = require('../models/user');
const Order = require('../models/order');

userRouter.post('/api/add-to-cart',auth,async (req, res)=> {
try {
   const {id} = req.body;
   const userId = req.user;
   const product  = await Product.findById(id);
   let user  = await User.findById(userId);
   if(user.cart.length ==0){

    user.cart.push({product, quantity: 1});

   }
   else{
    let foundProduct;
    let isProductFound = false;

    for (let i = 0; i < user.cart.length; i++){
        const prod = user.cart[i];
      
        if(prod.product. _id.equals(product._id)){
            isProductFound = true;      
            foundProduct = prod    
            break;
        }

    }
    if(foundProduct){
       foundProduct.quantity +=1 
    }
    else{
        user.cart.push({product, quantity: 1})
    }
   }

   user = await user.save();
   res.json({...user._doc});
} catch (error) {
    res.status(500).json({error: error.message})
}
})

userRouter.delete('/api/remove-from-cart/:id',auth,async (req, res)=> {
    try {
       const id = req.params.id;
       const userId = req.user;
       const product  = await Product.findById(id);
       let user  = await User.findById(userId);
    
     for (let i = 0; i < user.cart.length; i++){
        const prod = user.cart[i];
          
            if(prod.product. _id.equals(product._id)){
                if(user.cart[i].quantity ==1){
                 user.cart.splice(i, 1)
                }
                else{
                    user.cart[i].quantity -=1 
                }
                
                break;
            }
    
        }
       
    
       user = await user.save();
       res.json({...user._doc});
    } catch (error) {
        res.status(500).json({error: error.message})
    }
    })

    userRouter.post('/api/save-user-address',auth,async (req, res)=> {
        try {
           const userId = req.user;
           let user  = await User.findById(userId);
           user.address = req.body.address;
           
           user = await user.save();
           res.json(user);
     } catch (error) {
            res.status(500).json({error: error.message})
     }
 })    

 userRouter.post('/api/order',auth,async (req, res)=> {
    try {
       const {cart, totalPrice, address} = req.body;
       let products = [];
       for (let i = 0; i < cart.length; i++) {
        let product = await Product.findById(cart[i].product._id) 
        products.push({product,quantity: cart[i].quantity});
       }
       let user = await User.findById(req.user);
       user.cart = [];
       user =await user.save();
       let order = new Order({
        products,
        totalPrice,
        address,
        userId: req.user,
        orderedAt: new Date().getTime(),     
       })
       order =await order.save();
       res.json(order);
 } catch (error) {
        res.status(500).json({error: error.message})
 }
})

userRouter.get('/api/orders/me',auth,async (req, res)=> {
    try {
       let products = [];
     
       const orders = await Order.find({userId: req.user});
       
       res.json(orders);
 } catch (error) {
        res.status(500).json({error: error.message})
 }
})


module.exports = userRouter
