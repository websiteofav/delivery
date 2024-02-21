const express = require('express');

const auth = require("../middlewares/auth")
const Product = require('../models/product')

const productRouter = express.Router();


productRouter.get('/api/products',auth,async (req, res)=> {
try {
   const category = req.query.category;
   const products = await Product.find({
    category
   })

  
   res.json(products);
} catch (error) {
    res.status(500).json({error: error.message})
}
})

productRouter.get('/api/products/search/:id',auth,async (req, res)=> {
    try {
       const search = req.params.id;
       const products = await Product.find({
        name: {
            $regex: search, $options: "i"
        }
       })
    
      
       res.json(products);
    } catch (error) {
        res.status(500).json({error: error.message})
    }
    })

module.exports = productRouter;