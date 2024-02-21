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


productRouter.post('/api/rate-product',auth,async (req, res)=> {
    try {
        const {id, rating} = req.body;
        let product = await Product.findById(id)     
        for (let i = 0; i < product.ratings.length; i++) {
        let productRatings = product.ratings[i];
         if(productRatings.userId == req.user){
            product.ratings.splice(i, 1);
            break;
         }
        }
        const ratingSchema = {
        userId: req.user,
        rating
        }
        product.ratings.push(ratingSchema)
        product = await product.save();
        res.json(product);
        } catch (error) {
            res.status(500).json({error: error.message})
        }
        })
    

module.exports = productRouter;