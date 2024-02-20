const jwt = require("jsonwebtoken");
const User  = require("../models/user")

const admin = async (req, res, next)=>{
    try {
       const token  = req.header('Authorization'); 
       if(!token){
        return res.status(401).json({msg: "Access denied"});
       }
       const isVerified =   jwt.verify(token,"passwordKey")
       if(!isVerified){
        return res.status(401).json({msg: "Session expired"});
       }
       const user = await User.findById(isVerified.id)
       if(user.type == 'user' || user.type == 'seller'){
        return res.status(401).json({msg: "UnAuthorized"});
       }
       req.user = isVerified.id;
       req.token = token;
       next();
    } catch (error) {
    res.status(500).json({error: error.message}) 
    }
}

module.exports = admin