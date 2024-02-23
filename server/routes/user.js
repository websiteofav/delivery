const express = require('express');
const userRouter = express.Router();
const auth = require("../middlewares/auth")
const {Product} = require('../models/product');
const User = require('../models/user');

userRouter.post('/api/add-to-cart',auth,async (req, res)=> {
try {
   const {id} = req.body;
  // console.log(id);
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
       console.log(id)
    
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

module.exports = userRouter
