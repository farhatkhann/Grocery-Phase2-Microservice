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
    label "FILE::src\api\index.js"
    node_type "File"
  ]
  node [
    id 3
    label "FILE::src\api\middlewares\auth.js"
    node_type "File"
  ]
  node [
    id 4
    label "FILE::src\api\shopping.js"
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
    label "FILE::src\database\models\Cart.js"
    node_type "File"
  ]
  node [
    id 9
    label "FILE::src\database\models\index.js"
    node_type "File"
  ]
  node [
    id 10
    label "FILE::src\database\models\Order.js"
    node_type "File"
  ]
  node [
    id 11
    label "FUNC::transform(doc, ret){&#13;&#10;            delete ret.__v;&#13;&#10;        }"
    node_type "Function"
  ]
  node [
    id 12
    label "FILE::src\database\repository\shopping-repository.js"
    node_type "File"
  ]
  node [
    id 13
    label "FUNC::async Orders(customerId){&#13;&#10;&#13;&#10;        const orders = await OrderModel.find({customerId });&#13;&#10;        &#13;&#10;        return orders;&#13;&#10;&#13;&#10;    }"
    node_type "Function"
  ]
  node [
    id 14
    label "FUNC::async Cart(customerId){&#13;&#10;&#13;&#10;        const cartItems = await CartModel.find({ customerId: customerId });&#13;&#10;&#13;&#10;&#13;&#10;        if(cartItems){&#13;&#10;            return cartItems;&#13;&#10;        }&#13;&#10;&#13;&#10;        throw new Error('Data Not found!');&#13;&#10;    }"
    node_type "Function"
  ]
  node [
    id 15
    label "FUNC::async AddCartItem(customerId,item,qty,isRemove){&#13;&#10; &#13;&#10;            // return await CartModel.deleteMany();&#13;&#10; &#13;&#10;            const cart = await CartModel.findOne({ customerId: customerId })&#13;&#10;&#13;&#10;            const { _id } = item;&#13;&#10;&#13;&#10;            if(cart){&#13;&#10;                &#13;&#10;                let isExist = false;&#13;&#10;&#13;&#10;                let cartItems = cart.items;&#13;&#10;&#13;&#10;&#13;&#10;                if(cartItems.length > 0){&#13;&#10;&#13;&#10;                    cartItems.map(item => {&#13;&#10;                                                &#13;&#10;                        if(item.product._id.toString() === _id.toString()){&#13;&#10;                            if(isRemove){&#13;&#10;                                cartItems.splice(cartItems.indexOf(item), 1);&#13;&#10;                             }else{&#13;&#10;                               item.unit = qty;&#13;&#10;                            }&#13;&#10;                             isExist = true;&#13;&#10;                        }&#13;&#10;                    });&#13;&#10;                } &#13;&#10;                &#13;&#10;                if(!isExist &#38;&#38; !isRemove){&#13;&#10;                    cartItems.push({product: { ...item}, unit: qty });&#13;&#10;                }&#13;&#10;&#13;&#10;                cart.items = cartItems;&#13;&#10;&#13;&#10;                return await cart.save()&#13;&#10; &#13;&#10;            }else{&#13;&#10;&#13;&#10;               return await CartModel.create({&#13;&#10;                    customerId,&#13;&#10;                    items:[{product: { ...item}, unit: qty }]&#13;&#10;                })&#13;&#10;            }&#13;&#10;&#13;&#10;        &#13;&#10;    }"
    node_type "Function"
  ]
  node [
    id 16
    label "FUNC::async CreateNewOrder(customerId, txnId){&#13;&#10;&#13;&#10;        //required to verify payment through TxnId&#13;&#10;&#13;&#10;        const cart = await CartModel.findOne({ customerId: customerId })&#13;&#10;&#13;&#10;        if(cart){         &#13;&#10;            &#13;&#10;            let amount = 0;   &#13;&#10;&#13;&#10;            let cartItems = cart.items;&#13;&#10;&#13;&#10;            if(cartItems.length > 0){&#13;&#10;                //process Order&#13;&#10;                &#13;&#10;                cartItems.map(item => {&#13;&#10;                    amount += parseInt(item.product.price) *  parseInt(item.unit);   &#13;&#10;                });&#13;&#10;    &#13;&#10;                const orderId = uuidv4();&#13;&#10;    &#13;&#10;                const order = new OrderModel({&#13;&#10;                    orderId,&#13;&#10;                    customerId,&#13;&#10;                    amount,&#13;&#10;                    status: 'received',&#13;&#10;                    items: cartItems&#13;&#10;                })&#13;&#10;    &#13;&#10;                cart.items = [];&#13;&#10;                &#13;&#10;                const orderResult = await order.save();&#13;&#10;                await cart.save();&#13;&#10;                return orderResult;&#13;&#10;&#13;&#10;&#13;&#10;            }&#13;&#10;&#13;&#10; &#13;&#10;&#13;&#10;        }&#13;&#10;&#13;&#10;        return {}&#13;&#10;    }"
    node_type "Function"
  ]
  node [
    id 17
    label "FILE::src\express-app.js"
    node_type "File"
  ]
  node [
    id 18
    label "FILE::src\index.js"
    node_type "File"
  ]
  node [
    id 19
    label "FILE::src\run-parser.js"
    node_type "File"
  ]
  node [
    id 20
    label "FUNC::function toJSON(node) {&#13;&#10;    return {&#13;&#10;        type: node.type,&#13;&#10;        value: node.text,&#13;&#10;        startIndex: node.startIndex,&#13;&#10;        endIndex: node.endIndex,&#13;&#10;        startPosition: node.startPosition,&#13;&#10;        endPosition: node.endPosition,&#13;&#10;        children: node.children.map(child => toJSON(child))  // IMPORTANT FIX&#13;&#10;    };&#13;&#10;}"
    node_type "Function"
  ]
  node [
    id 21
    label "FUNC::function walk(dir, fileList = []) {&#13;&#10;    if (!fs.existsSync(dir)) return fileList;&#13;&#10;    const files = fs.readdirSync(dir);&#13;&#10;    files.forEach(f => {&#13;&#10;        const filePath = path.join(dir, f);&#13;&#10;        if (fs.lstatSync(filePath).isDirectory()) {&#13;&#10;            walk(filePath, fileList);&#13;&#10;        } else if (f.endsWith(&#34;.js&#34;)) {&#13;&#10;            fileList.push(filePath);&#13;&#10;        }&#13;&#10;    });&#13;&#10;    return fileList;&#13;&#10;}"
    node_type "Function"
  ]
  node [
    id 22
    label "FUNC::async function run() {&#13;&#10;    const parser = new Parser();&#13;&#10;    parser.setLanguage(JavaScript);&#13;&#10;&#13;&#10;    if (!JavaScript) {&#13;&#10;        console.error(&#34;&#10060; Tree-sitter JavaScript language failed to load!&#34;);&#13;&#10;        process.exit(1);&#13;&#10;    }&#13;&#10;&#13;&#10;    const foldersToScan = [&#34;src&#34;, &#34;api&#34;, &#34;routes&#34;, &#34;middleware&#34;];&#13;&#10;    let jsFiles = [];&#13;&#10;&#13;&#10;    foldersToScan.forEach(folder => {&#13;&#10;        jsFiles.push(...walk(path.join(projectRoot, folder)));&#13;&#10;    });&#13;&#10;&#13;&#10;    const results = [];&#13;&#10;&#13;&#10;    for (const file of jsFiles) {&#13;&#10;        const code = fs.readFileSync(file, &#34;utf8&#34;);&#13;&#10;        const tree = parser.parse(code);&#13;&#10;&#13;&#10;        results.push({&#13;&#10;            file: path.relative(projectRoot, file),&#13;&#10;            ast: toJSON(tree.rootNode)&#13;&#10;        });&#13;&#10;    }&#13;&#10;&#13;&#10;    const outputDir = path.join(projectRoot, &#34;src/datasets/annotations&#34;);&#13;&#10;    if (!fs.existsSync(outputDir)) {&#13;&#10;        fs.mkdirSync(outputDir, { recursive: true });&#13;&#10;    }&#13;&#10;&#13;&#10;    console.log(&#34;OUTPUT DIRECTORY:&#34;, outputDir);&#13;&#10;console.log(&#13;&#10;    &#34;FULL FILE PATH:&#34;,&#13;&#10;    path.join(outputDir, &#34;api-sementics.json&#34;)&#13;&#10;);&#13;&#10;&#13;&#10;&#13;&#10;    fs.writeFileSync(&#13;&#10;        path.join(outputDir, &#34;api-sementics.json&#34;),&#13;&#10;        JSON.stringify(results, null, 2)&#13;&#10;    );&#13;&#10;&#13;&#10;    console.log(&#34;api-sementics.json generated successfully.&#34;);&#13;&#10;}"
    node_type "Function"
  ]
  node [
    id 23
    label "FILE::src\services\shopping-service.js"
    node_type "File"
  ]
  node [
    id 24
    label "FUNC::constructor(){&#13;&#10;        this.repository = new ShoppingRepository();&#13;&#10;    }"
    node_type "Function"
  ]
  node [
    id 25
    label "FUNC::async GetCart({ _id }){&#13;&#10;        &#13;&#10;        const cartItems = await this.repository.Cart(_id);&#13;&#10;        return FormateData(cartItems);&#13;&#10;    }"
    node_type "Function"
  ]
  node [
    id 26
    label "FUNC::async PlaceOrder(userInput){&#13;&#10;&#13;&#10;        const { _id, txnNumber } = userInput&#13;&#10;&#13;&#10;        const orderResult = await this.repository.CreateNewOrder(_id, txnNumber);&#13;&#10;        &#13;&#10;        return FormateData(orderResult);&#13;&#10;    }"
    node_type "Function"
  ]
  node [
    id 27
    label "FUNC::async GetOrders(customerId){&#13;&#10;        &#13;&#10;        const orders = await this.repository.Orders(customerId);&#13;&#10;        return FormateData(orders)&#13;&#10;    }"
    node_type "Function"
  ]
  node [
    id 28
    label "FUNC::async GetOrderDetails({ _id,orderId }){&#13;&#10;        const orders = await this.repository.Orders(productId);&#13;&#10;        return FormateData(orders)&#13;&#10;    }"
    node_type "Function"
  ]
  node [
    id 29
    label "FUNC::async ManageCart(customerId, item,qty, isRemove){&#13;&#10;&#13;&#10;        const cartResult = await this.repository.AddCartItem(customerId,item,qty, isRemove);&#13;&#10;        return FormateData(cartResult);&#13;&#10;    }"
    node_type "Function"
  ]
  node [
    id 30
    label "FUNC::async SubscribeEvents(payload){&#13;&#10; &#13;&#10;        payload = JSON.parse(payload);&#13;&#10;        const { event, data } = payload;&#13;&#10;        const { userId, product, qty } = data;&#13;&#10;        &#13;&#10;        switch(event){&#13;&#10;            case 'ADD_TO_CART':&#13;&#10;                this.ManageCart(userId,product, qty, false);&#13;&#10;                break;&#13;&#10;            case 'REMOVE_FROM_CART':&#13;&#10;                this.ManageCart(userId,product, qty, true);&#13;&#10;                break;&#13;&#10;            default:&#13;&#10;                break;&#13;&#10;        }&#13;&#10; &#13;&#10;    }"
    node_type "Function"
  ]
  node [
    id 31
    label "FUNC::async GetOrderPayload(userId,order,event){&#13;&#10;&#13;&#10;       if(order){&#13;&#10;            const payload = { &#13;&#10;               event: event,&#13;&#10;               data: { userId, order }&#13;&#10;           };&#13;&#10;&#13;&#10;            return payload&#13;&#10;       }else{&#13;&#10;           return FormateData({error: 'No Order Available'});&#13;&#10;       }&#13;&#10;&#13;&#10;   }"
    node_type "Function"
  ]
  node [
    id 32
    label "FILE::src\services\shopping-service.test.js"
    node_type "File"
  ]
  node [
    id 33
    label "FILE::src\utils\app-errors.js"
    node_type "File"
  ]
  node [
    id 34
    label "FUNC::constructor(name,statusCode,description, isOperational, errorStack, logingErrorResponse){&#13;&#10;        super(description);&#13;&#10;        Object.setPrototypeOf(this,new.target.prototype);&#13;&#10;        this.name = name;&#13;&#10;        this.statusCode = statusCode;&#13;&#10;        this.isOperational = isOperational&#13;&#10;        this.errorStack = errorStack;&#13;&#10;        this.logError = logingErrorResponse;&#13;&#10;        Error.captureStackTrace(this);&#13;&#10;    }"
    node_type "Function"
  ]
  node [
    id 35
    label "FUNC::constructor(name, statusCode = STATUS_CODES.INTERNAL_ERROR, description ='Internal Server Error',isOperational = true,){&#13;&#10;        super(name,statusCode,description,isOperational);&#13;&#10;    }"
    node_type "Function"
  ]
  node [
    id 36
    label "FUNC::constructor(description = 'Bad request',logingErrorResponse){&#13;&#10;        super('NOT FOUND', STATUS_CODES.BAD_REQUEST,description,true, false, logingErrorResponse);&#13;&#10;    }"
    node_type "Function"
  ]
  node [
    id 37
    label "FUNC::constructor(description = 'Validation Error', errorStack){&#13;&#10;        super('BAD REQUEST', STATUS_CODES.BAD_REQUEST,description,true, errorStack);&#13;&#10;    }"
    node_type "Function"
  ]
  node [
    id 38
    label "FILE::src\utils\error-handler.js"
    node_type "File"
  ]
  node [
    id 39
    label "FUNC::constructor(){}"
    node_type "Function"
  ]
  node [
    id 40
    label "FUNC::async logError(err){&#13;&#10;        console.log('==================== Start Error Logger ===============');&#13;&#10;        LogErrors.log({&#13;&#10;            private: true,&#13;&#10;            level: 'error',&#13;&#10;            message: `${new Date()}-${JSON.stringify(err)}`&#13;&#10;          });&#13;&#10;        console.log('==================== End Error Logger ===============');&#13;&#10;        // log error with Logger plugins&#13;&#10;      &#13;&#10;        return false;&#13;&#10;    }"
    node_type "Function"
  ]
  node [
    id 41
    label "FUNC::isTrustError(error){&#13;&#10;        if(error instanceof AppError){&#13;&#10;            return error.isOperational;&#13;&#10;        }else{&#13;&#10;            return false;&#13;&#10;        }&#13;&#10;    }"
    node_type "Function"
  ]
  node [
    id 42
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
    target 10
    relation "CONTAINS"
  ]
  edge [
    source 0
    target 12
    relation "CONTAINS"
  ]
  edge [
    source 0
    target 17
    relation "CONTAINS"
  ]
  edge [
    source 0
    target 18
    relation "CONTAINS"
  ]
  edge [
    source 0
    target 19
    relation "CONTAINS"
  ]
  edge [
    source 0
    target 23
    relation "CONTAINS"
  ]
  edge [
    source 0
    target 32
    relation "CONTAINS"
  ]
  edge [
    source 0
    target 33
    relation "CONTAINS"
  ]
  edge [
    source 0
    target 38
    relation "CONTAINS"
  ]
  edge [
    source 0
    target 42
    relation "CONTAINS"
  ]
  edge [
    source 10
    target 11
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
    source 19
    target 20
    relation "HAS_FUNCTION"
  ]
  edge [
    source 19
    target 21
    relation "HAS_FUNCTION"
  ]
  edge [
    source 19
    target 22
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
    source 23
    target 27
    relation "HAS_FUNCTION"
  ]
  edge [
    source 23
    target 28
    relation "HAS_FUNCTION"
  ]
  edge [
    source 23
    target 29
    relation "HAS_FUNCTION"
  ]
  edge [
    source 23
    target 30
    relation "HAS_FUNCTION"
  ]
  edge [
    source 23
    target 31
    relation "HAS_FUNCTION"
  ]
  edge [
    source 33
    target 34
    relation "HAS_FUNCTION"
  ]
  edge [
    source 33
    target 35
    relation "HAS_FUNCTION"
  ]
  edge [
    source 33
    target 36
    relation "HAS_FUNCTION"
  ]
  edge [
    source 33
    target 37
    relation "HAS_FUNCTION"
  ]
  edge [
    source 38
    target 39
    relation "HAS_FUNCTION"
  ]
  edge [
    source 38
    target 40
    relation "HAS_FUNCTION"
  ]
  edge [
    source 38
    target 41
    relation "HAS_FUNCTION"
  ]
]
