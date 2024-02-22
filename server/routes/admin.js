const express = require('express');
const adminRouter = express.Router();
const admin = require("../middlewares/admin")
const {Product} = require('../models/product')

adminRouter.post('/admin/add-product',admin,async (req, res)=> {
try {
   const {name, description,quantity,images, price, category} = req.body;
   let product = new Product({
    name,
    description,
    quantity,
    images,
    price,
    category
   })
   
   product = await product.save();
   res.json(product);
} catch (error) {
    res.status(500).json({error: error.message})
}
})

adminRouter.get('/admin/get-product',admin,async (req, res)=> {
    try {
       const products = await Product.find();
       res.json(products);
    } catch (error) {
        res.status(500).json({error: error.message})
    }
    })

adminRouter.post('/admin/delete-product',admin,async (req, res)=> {
      try {
    const  {id}  = req.body;
   let products =  await Product.findByIdAndDelete(id);
    res.json(products);
} catch (error) {
            res.status(500).json({error: error.message})
   } 
 })
    
module.exports = adminRouter;