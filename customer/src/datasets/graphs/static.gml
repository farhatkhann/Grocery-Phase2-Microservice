graph [
  directed 1
  name "StaticCodeGraph"
  node [
    id 0
    label "PKG::src"
    node_type "Package"
  ]
  node [
    id 1
    label "FILE::src\api\app-events.js"
    node_type "File"
  ]
  node [
    id 2
    label "FILE::src\api\customer.js"
    node_type "File"
  ]
  node [
    id 3
    label "FILE::src\api\index.js"
    node_type "File"
  ]
  node [
    id 4
    label "FILE::src\api\middlewares\auth.js"
    node_type "File"
  ]
  node [
    id 5
    label "FILE::src\config\index.js"
    node_type "File"
  ]
  node [
    id 6
    label "FILE::src\database\connection.js"
    node_type "File"
  ]
  node [
    id 7
    label "FILE::src\database\index.js"
    node_type "File"
  ]
  node [
    id 8
    label "FILE::src\database\models\Address.js"
    node_type "File"
  ]
  node [
    id 9
    label "FILE::src\database\models\Customer.js"
    node_type "File"
  ]
  node [
    id 10
    label "FUNC::transform(doc, ret){&#13;&#10;            delete ret.password;&#13;&#10;            delete ret.salt;&#13;&#10;            delete ret.__v;&#13;&#10;        }"
    node_type "Function"
  ]
  node [
    id 11
    label "FILE::src\database\models\index.js"
    node_type "File"
  ]
  node [
    id 12
    label "FILE::src\database\repository\customer-repository.js"
    node_type "File"
  ]
  node [
    id 13
    label "FUNC::async CreateCustomer({ email, password, phone, salt }){&#13;&#10;&#13;&#10;        const customer = new CustomerModel({&#13;&#10;            email,&#13;&#10;            password,&#13;&#10;            salt,&#13;&#10;            phone,&#13;&#10;            address: []&#13;&#10;        })&#13;&#10;&#13;&#10;        const customerResult = await customer.save();&#13;&#10;        return customerResult;&#13;&#10;    }"
    node_type "Function"
  ]
  node [
    id 14
    label "FUNC::async CreateAddress({ _id, street, postalCode, city, country}){&#13;&#10;        &#13;&#10;        const profile = await CustomerModel.findById(_id);&#13;&#10;        &#13;&#10;        if(profile){&#13;&#10;            &#13;&#10;            const newAddress = new AddressModel({&#13;&#10;                street,&#13;&#10;                postalCode,&#13;&#10;                city,&#13;&#10;                country&#13;&#10;            })&#13;&#10;&#13;&#10;            await newAddress.save();&#13;&#10;&#13;&#10;            profile.address.push(newAddress);&#13;&#10;        }&#13;&#10;&#13;&#10;        return await profile.save();&#13;&#10;    }"
    node_type "Function"
  ]
  node [
    id 15
    label "FUNC::async FindCustomer({ email }){&#13;&#10;        const existingCustomer = await CustomerModel.findOne({ email: email });&#13;&#10;        return existingCustomer;&#13;&#10;    }"
    node_type "Function"
  ]
  node [
    id 16
    label "FUNC::async FindCustomerById({ id }){&#13;&#10;&#13;&#10;        const existingCustomer = await CustomerModel.findById(id).populate('address');&#13;&#10;        // existingCustomer.cart = [];&#13;&#10;        // existingCustomer.orders = [];&#13;&#10;        // existingCustomer.wishlist = [];&#13;&#10;&#13;&#10;        // await existingCustomer.save();&#13;&#10;        return existingCustomer;&#13;&#10;    }"
    node_type "Function"
  ]
  node [
    id 17
    label "FUNC::async Wishlist(customerId){&#13;&#10;&#13;&#10;        const profile = await CustomerModel.findById(customerId).populate('wishlist');&#13;&#10;       &#13;&#10;        return profile.wishlist;&#13;&#10;    }"
    node_type "Function"
  ]
  node [
    id 18
    label "FUNC::async AddWishlistItem(customerId, { _id, name, desc, price, available, banner}){&#13;&#10;        &#13;&#10;        const product = {&#13;&#10;            _id, name, desc, price, available, banner&#13;&#10;        };&#13;&#10;&#13;&#10;        const profile = await CustomerModel.findById(customerId).populate('wishlist');&#13;&#10;       &#13;&#10;        if(profile){&#13;&#10;&#13;&#10;             let wishlist = profile.wishlist;&#13;&#10;  &#13;&#10;            if(wishlist.length > 0){&#13;&#10;                let isExist = false;&#13;&#10;                wishlist.map(item => {&#13;&#10;                    if(item._id.toString() === product._id.toString()){&#13;&#10;                       const index = wishlist.indexOf(item);&#13;&#10;                       wishlist.splice(index,1);&#13;&#10;                       isExist = true;&#13;&#10;                    }&#13;&#10;                });&#13;&#10;&#13;&#10;                if(!isExist){&#13;&#10;                    wishlist.push(product);&#13;&#10;                }&#13;&#10;&#13;&#10;            }else{&#13;&#10;                wishlist.push(product);&#13;&#10;            }&#13;&#10;&#13;&#10;            profile.wishlist = wishlist;&#13;&#10;        }&#13;&#10;&#13;&#10;        const profileResult = await profile.save();      &#13;&#10;&#13;&#10;        return profileResult.wishlist;&#13;&#10;&#13;&#10;    }"
    node_type "Function"
  ]
  node [
    id 19
    label "FUNC::async AddCartItem(customerId, { _id, name, price, banner},qty, isRemove){&#13;&#10;&#13;&#10; &#13;&#10;        const profile = await CustomerModel.findById(customerId).populate('cart');&#13;&#10;&#13;&#10;&#13;&#10;        if(profile){ &#13;&#10; &#13;&#10;            const cartItem = {&#13;&#10;                product: { _id, name, price, banner },&#13;&#10;                unit: qty,&#13;&#10;            };&#13;&#10;          &#13;&#10;            let cartItems = profile.cart;&#13;&#10;            &#13;&#10;            if(cartItems.length > 0){&#13;&#10;                let isExist = false;&#13;&#10;                 cartItems.map(item => {&#13;&#10;                    if(item.product._id.toString() === _id.toString()){&#13;&#10;&#13;&#10;                        if(isRemove){&#13;&#10;                            cartItems.splice(cartItems.indexOf(item), 1);&#13;&#10;                        }else{&#13;&#10;                            item.unit = qty;&#13;&#10;                        }&#13;&#10;                        isExist = true;&#13;&#10;                    }&#13;&#10;                });&#13;&#10;&#13;&#10;                if(!isExist){&#13;&#10;                    cartItems.push(cartItem);&#13;&#10;                } &#13;&#10;            }else{&#13;&#10;                cartItems.push(cartItem);&#13;&#10;            }&#13;&#10;&#13;&#10;            profile.cart = cartItems;&#13;&#10;&#13;&#10;            return await profile.save();&#13;&#10;        }&#13;&#10;        &#13;&#10;        throw new Error('Unable to add to cart!');&#13;&#10;    }"
    node_type "Function"
  ]
  node [
    id 20
    label "FUNC::async AddOrderToProfile(customerId, order){&#13;&#10; &#13;&#10;        const profile = await CustomerModel.findById(customerId);&#13;&#10;&#13;&#10;        if(profile){ &#13;&#10;            &#13;&#10;            if(profile.orders == undefined){&#13;&#10;                profile.orders = []&#13;&#10;            }&#13;&#10;            profile.orders.push(order);&#13;&#10;&#13;&#10;            profile.cart = [];&#13;&#10;&#13;&#10;            const profileResult = await profile.save();&#13;&#10;&#13;&#10;            return profileResult;&#13;&#10;        }&#13;&#10;        &#13;&#10;        throw new Error('Unable to add to order!');&#13;&#10;    }"
    node_type "Function"
  ]
  node [
    id 21
    label "FILE::src\express-app.js"
    node_type "File"
  ]
  node [
    id 22
    label "FILE::src\index.js"
    node_type "File"
  ]
  node [
    id 23
    label "FILE::src\run-parser.js"
    node_type "File"
  ]
  node [
    id 24
    label "FUNC::function toJSON(node) {&#13;&#10;    return {&#13;&#10;        type: node.type,&#13;&#10;        value: node.text,&#13;&#10;        startIndex: node.startIndex,&#13;&#10;        endIndex: node.endIndex,&#13;&#10;        startPosition: node.startPosition,&#13;&#10;        endPosition: node.endPosition,&#13;&#10;        children: node.children.map(child => toJSON(child))  // IMPORTANT FIX&#13;&#10;    };&#13;&#10;}"
    node_type "Function"
  ]
  node [
    id 25
    label "FUNC::function walk(dir, fileList = []) {&#13;&#10;    if (!fs.existsSync(dir)) return fileList;&#13;&#10;    const files = fs.readdirSync(dir);&#13;&#10;    files.forEach(f => {&#13;&#10;        const filePath = path.join(dir, f);&#13;&#10;        if (fs.lstatSync(filePath).isDirectory()) {&#13;&#10;            walk(filePath, fileList);&#13;&#10;        } else if (f.endsWith(&#34;.js&#34;)) {&#13;&#10;            fileList.push(filePath);&#13;&#10;        }&#13;&#10;    });&#13;&#10;    return fileList;&#13;&#10;}"
    node_type "Function"
  ]
  node [
    id 26
    label "FUNC::async function run() {&#13;&#10;    const parser = new Parser();&#13;&#10;    parser.setLanguage(JavaScript);&#13;&#10;&#13;&#10;    if (!JavaScript) {&#13;&#10;        console.error(&#34;&#10060; Tree-sitter JavaScript language failed to load!&#34;);&#13;&#10;        process.exit(1);&#13;&#10;    }&#13;&#10;&#13;&#10;    const foldersToScan = [&#34;src&#34;, &#34;api&#34;, &#34;routes&#34;, &#34;middleware&#34;];&#13;&#10;    let jsFiles = [];&#13;&#10;&#13;&#10;    foldersToScan.forEach(folder => {&#13;&#10;        jsFiles.push(...walk(path.join(projectRoot, folder)));&#13;&#10;    });&#13;&#10;&#13;&#10;    const results = [];&#13;&#10;&#13;&#10;    for (const file of jsFiles) {&#13;&#10;        const code = fs.readFileSync(file, &#34;utf8&#34;);&#13;&#10;        const tree = parser.parse(code);&#13;&#10;&#13;&#10;        results.push({&#13;&#10;            file: path.relative(projectRoot, file),&#13;&#10;            ast: toJSON(tree.rootNode)&#13;&#10;        });&#13;&#10;    }&#13;&#10;&#13;&#10;    const outputDir = path.join(projectRoot, &#34;src/datasets/annotations&#34;);&#13;&#10;    if (!fs.existsSync(outputDir)) {&#13;&#10;        fs.mkdirSync(outputDir, { recursive: true });&#13;&#10;    }&#13;&#10;&#13;&#10;    console.log(&#34;OUTPUT DIRECTORY:&#34;, outputDir);&#13;&#10;console.log(&#13;&#10;    &#34;FULL FILE PATH:&#34;,&#13;&#10;    path.join(outputDir, &#34;api-sementics.json&#34;)&#13;&#10;);&#13;&#10;&#13;&#10;&#13;&#10;    fs.writeFileSync(&#13;&#10;        path.join(outputDir, &#34;api-sementics.json&#34;),&#13;&#10;        JSON.stringify(results, null, 2)&#13;&#10;    );&#13;&#10;&#13;&#10;    console.log(&#34;api-sementics.json generated successfully.&#34;);&#13;&#10;}"
    node_type "Function"
  ]
  node [
    id 27
    label "FILE::src\services\customer-service.js"
    node_type "File"
  ]
  node [
    id 28
    label "FUNC::constructor(){&#13;&#10;        this.repository = new CustomerRepository();&#13;&#10;    }"
    node_type "Function"
  ]
  node [
    id 29
    label "FUNC::async SignIn(userInputs){&#13;&#10;&#13;&#10;        const { email, password } = userInputs;&#13;&#10;        &#13;&#10;        const existingCustomer = await this.repository.FindCustomer({ email});&#13;&#10;&#13;&#10;        if(existingCustomer){&#13;&#10;            &#13;&#10;            const validPassword = await ValidatePassword(password, existingCustomer.password, existingCustomer.salt);&#13;&#10;            if(validPassword){&#13;&#10;                const token = await GenerateSignature({ email: existingCustomer.email, _id: existingCustomer._id});&#13;&#10;                return FormateData({id: existingCustomer._id, token });&#13;&#10;            }&#13;&#10;        }&#13;&#10;&#13;&#10;        return FormateData(null);&#13;&#10;    }"
    node_type "Function"
  ]
  node [
    id 30
    label "FUNC::async SignUp(userInputs){&#13;&#10;        &#13;&#10;        const { email, password, phone } = userInputs;&#13;&#10;        &#13;&#10;        // create salt&#13;&#10;        let salt = await GenerateSalt();&#13;&#10;        &#13;&#10;        let userPassword = await GeneratePassword(password, salt);&#13;&#10;        &#13;&#10;        const existingCustomer = await this.repository.CreateCustomer({ email, password: userPassword, phone, salt});&#13;&#10;        &#13;&#10;        const token = await GenerateSignature({ email: email, _id: existingCustomer._id});&#13;&#10;        return FormateData({id: existingCustomer._id, token });&#13;&#10;&#13;&#10;    }"
    node_type "Function"
  ]
  node [
    id 31
    label "FUNC::async AddNewAddress(_id,userInputs){&#13;&#10;        &#13;&#10;        const { street, postalCode, city,country} = userInputs;&#13;&#10;    &#13;&#10;        const addressResult = await this.repository.CreateAddress({ _id, street, postalCode, city,country})&#13;&#10;&#13;&#10;        return FormateData(addressResult);&#13;&#10;    }"
    node_type "Function"
  ]
  node [
    id 32
    label "FUNC::async GetProfile(id){&#13;&#10;&#13;&#10;        const existingCustomer = await this.repository.FindCustomerById({id});&#13;&#10;        return FormateData(existingCustomer);&#13;&#10;    }"
    node_type "Function"
  ]
  node [
    id 33
    label "FUNC::async GetShopingDetails(id){&#13;&#10;&#13;&#10;        const existingCustomer = await this.repository.FindCustomerById({id});&#13;&#10;&#13;&#10;        if(existingCustomer){&#13;&#10;            // const orders = await this.shopingRepository.Orders(id);&#13;&#10;           return FormateData(existingCustomer);&#13;&#10;        }       &#13;&#10;        return FormateData({ msg: 'Error'});&#13;&#10;    }"
    node_type "Function"
  ]
  node [
    id 34
    label "FUNC::async GetWishList(customerId){&#13;&#10;        const wishListItems = await this.repository.Wishlist(customerId);&#13;&#10;        return FormateData(wishListItems);&#13;&#10;    }"
    node_type "Function"
  ]
  node [
    id 35
    label "FUNC::async AddToWishlist(customerId, product){&#13;&#10;         const wishlistResult = await this.repository.AddWishlistItem(customerId, product);        &#13;&#10;        return FormateData(wishlistResult);&#13;&#10;    }"
    node_type "Function"
  ]
  node [
    id 36
    label "FUNC::async ManageCart(customerId, product, qty, isRemove){&#13;&#10;        const cartResult = await this.repository.AddCartItem(customerId, product, qty, isRemove);        &#13;&#10;       return FormateData(cartResult);&#13;&#10;    }"
    node_type "Function"
  ]
  node [
    id 37
    label "FUNC::async ManageOrder(customerId, order){&#13;&#10;        const orderResult = await this.repository.AddOrderToProfile(customerId, order);&#13;&#10;        return FormateData(orderResult);&#13;&#10;    }"
    node_type "Function"
  ]
  node [
    id 38
    label "FUNC::async SubscribeEvents(payload){&#13;&#10; &#13;&#10;        console.log('Triggering.... Customer Events')&#13;&#10;&#13;&#10;        payload = JSON.parse(payload)&#13;&#10;&#13;&#10;        const { event, data } =  payload;&#13;&#10;&#13;&#10;        const { userId, product, order, qty } = data;&#13;&#10;&#13;&#10;        switch(event){&#13;&#10;            case 'ADD_TO_WISHLIST':&#13;&#10;            case 'REMOVE_FROM_WISHLIST':&#13;&#10;                this.AddToWishlist(userId,product)&#13;&#10;                break;&#13;&#10;            case 'ADD_TO_CART':&#13;&#10;                this.ManageCart(userId,product, qty, false);&#13;&#10;                break;&#13;&#10;            case 'REMOVE_FROM_CART':&#13;&#10;                this.ManageCart(userId,product,qty, true);&#13;&#10;                break;&#13;&#10;            case 'CREATE_ORDER':&#13;&#10;                this.ManageOrder(userId,order);&#13;&#10;                break;&#13;&#10;            default:&#13;&#10;                break;&#13;&#10;        }&#13;&#10; &#13;&#10;    }"
    node_type "Function"
  ]
  node [
    id 39
    label "FILE::src\services\customer-service.test.js"
    node_type "File"
  ]
  node [
    id 40
    label "FILE::src\utils\app-errors.js"
    node_type "File"
  ]
  node [
    id 41
    label "FUNC::constructor(name,statusCode,description, isOperational, errorStack, logingErrorResponse){&#13;&#10;        super(description);&#13;&#10;        Object.setPrototypeOf(this,new.target.prototype);&#13;&#10;        this.name = name;&#13;&#10;        this.statusCode = statusCode;&#13;&#10;        this.isOperational = isOperational&#13;&#10;        this.errorStack = errorStack;&#13;&#10;        this.logError = logingErrorResponse;&#13;&#10;        Error.captureStackTrace(this);&#13;&#10;    }"
    node_type "Function"
  ]
  node [
    id 42
    label "FUNC::constructor(name, statusCode = STATUS_CODES.INTERNAL_ERROR, description ='Internal Server Error',isOperational = true,){&#13;&#10;        super(name,statusCode,description,isOperational);&#13;&#10;    }"
    node_type "Function"
  ]
  node [
    id 43
    label "FUNC::constructor(description = 'Bad request',logingErrorResponse){&#13;&#10;        super('NOT FOUND', STATUS_CODES.BAD_REQUEST,description,true, false, logingErrorResponse);&#13;&#10;    }"
    node_type "Function"
  ]
  node [
    id 44
    label "FUNC::constructor(description = 'Validation Error', errorStack){&#13;&#10;        super('BAD REQUEST', STATUS_CODES.BAD_REQUEST,description,true, errorStack);&#13;&#10;    }"
    node_type "Function"
  ]
  node [
    id 45
    label "FILE::src\utils\error-handler.js"
    node_type "File"
  ]
  node [
    id 46
    label "FUNC::constructor(){}"
    node_type "Function"
  ]
  node [
    id 47
    label "FUNC::async logError(err){&#13;&#10;        console.log('==================== Start Error Logger ===============');&#13;&#10;        LogErrors.log({&#13;&#10;            private: true,&#13;&#10;            level: 'error',&#13;&#10;            message: `${new Date()}-${JSON.stringify(err)}`&#13;&#10;          });&#13;&#10;        console.log('==================== End Error Logger ===============');&#13;&#10;        // log error with Logger plugins&#13;&#10;      &#13;&#10;        return false;&#13;&#10;    }"
    node_type "Function"
  ]
  node [
    id 48
    label "FUNC::isTrustError(error){&#13;&#10;        if(error instanceof AppError){&#13;&#10;            return error.isOperational;&#13;&#10;        }else{&#13;&#10;            return false;&#13;&#10;        }&#13;&#10;    }"
    node_type "Function"
  ]
  node [
    id 49
    label "FILE::src\utils\index.js"
    node_type "File"
  ]
  edge [
    source 0
    target 1
    relation "CONTAINS"
  ]
  edge [
    source 0
    target 2
    relation "CONTAINS"
  ]
  edge [
    source 0
    target 3
    relation "CONTAINS"
  ]
  edge [
    source 0
    target 4
    relation "CONTAINS"
  ]
  edge [
    source 0
    target 5
    relation "CONTAINS"
  ]
  edge [
    source 0
    target 6
    relation "CONTAINS"
  ]
  edge [
    source 0
    target 7
    relation "CONTAINS"
  ]
  edge [
    source 0
    target 8
    relation "CONTAINS"
  ]
  edge [
    source 0
    target 9
    relation "CONTAINS"
  ]
  edge [
    source 0
    target 11
    relation "CONTAINS"
  ]
  edge [
    source 0
    target 12
    relation "CONTAINS"
  ]
  edge [
    source 0
    target 21
    relation "CONTAINS"
  ]
  edge [
    source 0
    target 22
    relation "CONTAINS"
  ]
  edge [
    source 0
    target 23
    relation "CONTAINS"
  ]
  edge [
    source 0
    target 27
    relation "CONTAINS"
  ]
  edge [
    source 0
    target 39
    relation "CONTAINS"
  ]
  edge [
    source 0
    target 40
    relation "CONTAINS"
  ]
  edge [
    source 0
    target 45
    relation "CONTAINS"
  ]
  edge [
    source 0
    target 49
    relation "CONTAINS"
  ]
  edge [
    source 9
    target 10
    relation "HAS_FUNCTION"
  ]
  edge [
    source 12
    target 13
    relation "HAS_FUNCTION"
  ]
  edge [
    source 12
    target 14
    relation "HAS_FUNCTION"
  ]
  edge [
    source 12
    target 15
    relation "HAS_FUNCTION"
  ]
  edge [
    source 12
    target 16
    relation "HAS_FUNCTION"
  ]
  edge [
    source 12
    target 17
    relation "HAS_FUNCTION"
  ]
  edge [
    source 12
    target 18
    relation "HAS_FUNCTION"
  ]
  edge [
    source 12
    target 19
    relation "HAS_FUNCTION"
  ]
  edge [
    source 12
    target 20
    relation "HAS_FUNCTION"
  ]
  edge [
    source 23
    target 24
    relation "HAS_FUNCTION"
  ]
  edge [
    source 23
    target 25
    relation "HAS_FUNCTION"
  ]
  edge [
    source 23
    target 26
    relation "HAS_FUNCTION"
  ]
  edge [
    source 27
    target 28
    relation "HAS_FUNCTION"
  ]
  edge [
    source 27
    target 29
    relation "HAS_FUNCTION"
  ]
  edge [
    source 27
    target 30
    relation "HAS_FUNCTION"
  ]
  edge [
    source 27
    target 31
    relation "HAS_FUNCTION"
  ]
  edge [
    source 27
    target 32
    relation "HAS_FUNCTION"
  ]
  edge [
    source 27
    target 33
    relation "HAS_FUNCTION"
  ]
  edge [
    source 27
    target 34
    relation "HAS_FUNCTION"
  ]
  edge [
    source 27
    target 35
    relation "HAS_FUNCTION"
  ]
  edge [
    source 27
    target 36
    relation "HAS_FUNCTION"
  ]
  edge [
    source 27
    target 37
    relation "HAS_FUNCTION"
  ]
  edge [
    source 27
    target 38
    relation "HAS_FUNCTION"
  ]
  edge [
    source 40
    target 41
    relation "HAS_FUNCTION"
  ]
  edge [
    source 40
    target 42
    relation "HAS_FUNCTION"
  ]
  edge [
    source 40
    target 43
    relation "HAS_FUNCTION"
  ]
  edge [
    source 40
    target 44
    relation "HAS_FUNCTION"
  ]
  edge [
    source 45
    target 46
    relation "HAS_FUNCTION"
  ]
  edge [
    source 45
    target 47
    relation "HAS_FUNCTION"
  ]
  edge [
    source 45
    target 48
    relation "HAS_FUNCTION"
  ]
]
