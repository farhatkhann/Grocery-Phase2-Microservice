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
    label "FILE::src\api\products.js"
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
    label "FILE::src\database\models\index.js"
    node_type "File"
  ]
  node [
    id 9
    label "FILE::src\database\models\Product.js"
    node_type "File"
  ]
  node [
    id 10
    label "FILE::src\database\repository\product-repository.js"
    node_type "File"
  ]
  node [
    id 11
    label "FUNC::async CreateProduct({ name, desc, type, unit,price, available, suplier, banner }){&#13;&#10;&#13;&#10;        const product = new ProductModel({&#13;&#10;            name, desc, type, unit,price, available, suplier, banner&#13;&#10;        })&#13;&#10;&#13;&#10;    //    return await ProductModel.findByIdAndDelete('607286419f4a1007c1fa7f40');&#13;&#10;&#13;&#10;        const productResult = await product.save();&#13;&#10;        return productResult;&#13;&#10;    }"
    node_type "Function"
  ]
  node [
    id 12
    label "FUNC::async Products(){&#13;&#10;        return await ProductModel.find();&#13;&#10;    }"
    node_type "Function"
  ]
  node [
    id 13
    label "FUNC::async FindById(id){&#13;&#10;        &#13;&#10;       return await ProductModel.findById(id);&#13;&#10;&#13;&#10;    }"
    node_type "Function"
  ]
  node [
    id 14
    label "FUNC::async FindByCategory(category){&#13;&#10;&#13;&#10;        const products = await ProductModel.find({ type: category});&#13;&#10;&#13;&#10;        return products;&#13;&#10;    }"
    node_type "Function"
  ]
  node [
    id 15
    label "FUNC::async FindSelectedProducts(selectedIds){&#13;&#10;        const products = await ProductModel.find().where('_id').in(selectedIds.map(_id => _id)).exec();&#13;&#10;        return products;&#13;&#10;    }"
    node_type "Function"
  ]
  node [
    id 16
    label "FILE::src\express-app.js"
    node_type "File"
  ]
  node [
    id 17
    label "FILE::src\index.js"
    node_type "File"
  ]
  node [
    id 18
    label "FILE::src\run-parser.js"
    node_type "File"
  ]
  node [
    id 19
    label "FUNC::function toJSON(node) {&#13;&#10;    return {&#13;&#10;        type: node.type,&#13;&#10;        value: node.text,&#13;&#10;        startIndex: node.startIndex,&#13;&#10;        endIndex: node.endIndex,&#13;&#10;        startPosition: node.startPosition,&#13;&#10;        endPosition: node.endPosition,&#13;&#10;        children: node.children.map(child => toJSON(child))  // IMPORTANT FIX&#13;&#10;    };&#13;&#10;}"
    node_type "Function"
  ]
  node [
    id 20
    label "FUNC::function walk(dir, fileList = []) {&#13;&#10;    if (!fs.existsSync(dir)) return fileList;&#13;&#10;    const files = fs.readdirSync(dir);&#13;&#10;    files.forEach(f => {&#13;&#10;        const filePath = path.join(dir, f);&#13;&#10;        if (fs.lstatSync(filePath).isDirectory()) {&#13;&#10;            walk(filePath, fileList);&#13;&#10;        } else if (f.endsWith(&#34;.js&#34;)) {&#13;&#10;            fileList.push(filePath);&#13;&#10;        }&#13;&#10;    });&#13;&#10;    return fileList;&#13;&#10;}"
    node_type "Function"
  ]
  node [
    id 21
    label "FUNC::async function run() {&#13;&#10;    const parser = new Parser();&#13;&#10;    parser.setLanguage(JavaScript);&#13;&#10;&#13;&#10;    if (!JavaScript) {&#13;&#10;        console.error(&#34;&#10060; Tree-sitter JavaScript language failed to load!&#34;);&#13;&#10;        process.exit(1);&#13;&#10;    }&#13;&#10;&#13;&#10;    const foldersToScan = [&#34;src&#34;, &#34;api&#34;, &#34;routes&#34;, &#34;middleware&#34;];&#13;&#10;    let jsFiles = [];&#13;&#10;&#13;&#10;    foldersToScan.forEach(folder => {&#13;&#10;        jsFiles.push(...walk(path.join(projectRoot, folder)));&#13;&#10;    });&#13;&#10;&#13;&#10;    const results = [];&#13;&#10;&#13;&#10;    for (const file of jsFiles) {&#13;&#10;        const code = fs.readFileSync(file, &#34;utf8&#34;);&#13;&#10;        const tree = parser.parse(code);&#13;&#10;&#13;&#10;        results.push({&#13;&#10;            file: path.relative(projectRoot, file),&#13;&#10;            ast: toJSON(tree.rootNode)&#13;&#10;        });&#13;&#10;    }&#13;&#10;&#13;&#10;    const outputDir = path.join(projectRoot, &#34;src/datasets/annotations&#34;);&#13;&#10;    if (!fs.existsSync(outputDir)) {&#13;&#10;        fs.mkdirSync(outputDir, { recursive: true });&#13;&#10;    }&#13;&#10;&#13;&#10;    console.log(&#34;OUTPUT DIRECTORY:&#34;, outputDir);&#13;&#10;console.log(&#13;&#10;    &#34;FULL FILE PATH:&#34;,&#13;&#10;    path.join(outputDir, &#34;api-sementics.json&#34;)&#13;&#10;);&#13;&#10;&#13;&#10;&#13;&#10;    fs.writeFileSync(&#13;&#10;        path.join(outputDir, &#34;api-sementics.json&#34;),&#13;&#10;        JSON.stringify(results, null, 2)&#13;&#10;    );&#13;&#10;&#13;&#10;    console.log(&#34;api-sementics.json generated successfully.&#34;);&#13;&#10;}"
    node_type "Function"
  ]
  node [
    id 22
    label "FILE::src\services\product-service.js"
    node_type "File"
  ]
  node [
    id 23
    label "FUNC::constructor(){&#13;&#10;        this.repository = new ProductRepository();&#13;&#10;    }"
    node_type "Function"
  ]
  node [
    id 24
    label "FUNC::async CreateProduct(productInputs){&#13;&#10;&#13;&#10;        const productResult = await this.repository.CreateProduct(productInputs)&#13;&#10;        return FormateData(productResult);&#13;&#10;    }"
    node_type "Function"
  ]
  node [
    id 25
    label "FUNC::async GetProducts(){&#13;&#10;        const products = await this.repository.Products();&#13;&#10;&#13;&#10;        let categories = {};&#13;&#10;&#13;&#10;        products.map(({ type }) => {&#13;&#10;            categories[type] = type;&#13;&#10;        });&#13;&#10;        &#13;&#10;        return FormateData({&#13;&#10;            products,&#13;&#10;            categories:  Object.keys(categories)  &#13;&#10;           })&#13;&#10;&#13;&#10;    }"
    node_type "Function"
  ]
  node [
    id 26
    label "FUNC::async GetProductDescription(productId){&#13;&#10;        &#13;&#10;        const product = await this.repository.FindById(productId);&#13;&#10;        return FormateData(product)&#13;&#10;    }"
    node_type "Function"
  ]
  node [
    id 27
    label "FUNC::async GetProductsByCategory(category){&#13;&#10;&#13;&#10;        const products = await this.repository.FindByCategory(category);&#13;&#10;        return FormateData(products)&#13;&#10;&#13;&#10;    }"
    node_type "Function"
  ]
  node [
    id 28
    label "FUNC::async GetSelectedProducts(selectedIds){&#13;&#10;        &#13;&#10;        const products = await this.repository.FindSelectedProducts(selectedIds);&#13;&#10;        return FormateData(products);&#13;&#10;    }"
    node_type "Function"
  ]
  node [
    id 29
    label "FUNC::async GetProductPayload(userId,{ productId, qty },event){&#13;&#10;&#13;&#10;         const product = await this.repository.FindById(productId);&#13;&#10;&#13;&#10;        if(product){&#13;&#10;             const payload = { &#13;&#10;                event: event,&#13;&#10;                data: { userId, product, qty}&#13;&#10;            };&#13;&#10; &#13;&#10;             return FormateData(payload)&#13;&#10;        }else{&#13;&#10;            return FormateData({error: 'No product Available'});&#13;&#10;        }&#13;&#10;&#13;&#10;    }"
    node_type "Function"
  ]
  node [
    id 30
    label "FILE::src\services\product-service.test.js"
    node_type "File"
  ]
  node [
    id 31
    label "FILE::src\utils\app-errors.js"
    node_type "File"
  ]
  node [
    id 32
    label "FUNC::constructor(name,statusCode,description, isOperational, errorStack, logingErrorResponse){&#13;&#10;        super(description);&#13;&#10;        Object.setPrototypeOf(this,new.target.prototype);&#13;&#10;        this.name = name;&#13;&#10;        this.statusCode = statusCode;&#13;&#10;        this.isOperational = isOperational&#13;&#10;        this.errorStack = errorStack;&#13;&#10;        this.logError = logingErrorResponse;&#13;&#10;        Error.captureStackTrace(this);&#13;&#10;    }"
    node_type "Function"
  ]
  node [
    id 33
    label "FUNC::constructor(name, statusCode = STATUS_CODES.INTERNAL_ERROR, description ='Internal Server Error',isOperational = true,){&#13;&#10;        super(name,statusCode,description,isOperational);&#13;&#10;    }"
    node_type "Function"
  ]
  node [
    id 34
    label "FUNC::constructor(description = 'Bad request',logingErrorResponse){&#13;&#10;        super('NOT FOUND', STATUS_CODES.BAD_REQUEST,description,true, false, logingErrorResponse);&#13;&#10;    }"
    node_type "Function"
  ]
  node [
    id 35
    label "FUNC::constructor(description = 'Validation Error', errorStack){&#13;&#10;        super('BAD REQUEST', STATUS_CODES.BAD_REQUEST,description,true, errorStack);&#13;&#10;    }"
    node_type "Function"
  ]
  node [
    id 36
    label "FILE::src\utils\error-handler.js"
    node_type "File"
  ]
  node [
    id 37
    label "FUNC::constructor(){}"
    node_type "Function"
  ]
  node [
    id 38
    label "FUNC::async logError(err){&#13;&#10;        console.log('==================== Start Error Logger ===============');&#13;&#10;        LogErrors.log({&#13;&#10;            private: true,&#13;&#10;            level: 'error',&#13;&#10;            message: `${new Date()}-${JSON.stringify(err)}`&#13;&#10;          });&#13;&#10;        console.log('==================== End Error Logger ===============');&#13;&#10;        // log error with Logger plugins&#13;&#10;      &#13;&#10;        return false;&#13;&#10;    }"
    node_type "Function"
  ]
  node [
    id 39
    label "FUNC::isTrustError(error){&#13;&#10;        if(error instanceof AppError){&#13;&#10;            return error.isOperational;&#13;&#10;        }else{&#13;&#10;            return false;&#13;&#10;        }&#13;&#10;    }"
    node_type "Function"
  ]
  node [
    id 40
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
    target 16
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
    target 22
    relation "CONTAINS"
  ]
  edge [
    source 0
    target 30
    relation "CONTAINS"
  ]
  edge [
    source 0
    target 31
    relation "CONTAINS"
  ]
  edge [
    source 0
    target 36
    relation "CONTAINS"
  ]
  edge [
    source 0
    target 40
    relation "CONTAINS"
  ]
  edge [
    source 10
    target 11
    relation "HAS_FUNCTION"
  ]
  edge [
    source 10
    target 12
    relation "HAS_FUNCTION"
  ]
  edge [
    source 10
    target 13
    relation "HAS_FUNCTION"
  ]
  edge [
    source 10
    target 14
    relation "HAS_FUNCTION"
  ]
  edge [
    source 10
    target 15
    relation "HAS_FUNCTION"
  ]
  edge [
    source 18
    target 19
    relation "HAS_FUNCTION"
  ]
  edge [
    source 18
    target 20
    relation "HAS_FUNCTION"
  ]
  edge [
    source 18
    target 21
    relation "HAS_FUNCTION"
  ]
  edge [
    source 22
    target 23
    relation "HAS_FUNCTION"
  ]
  edge [
    source 22
    target 24
    relation "HAS_FUNCTION"
  ]
  edge [
    source 22
    target 25
    relation "HAS_FUNCTION"
  ]
  edge [
    source 22
    target 26
    relation "HAS_FUNCTION"
  ]
  edge [
    source 22
    target 27
    relation "HAS_FUNCTION"
  ]
  edge [
    source 22
    target 28
    relation "HAS_FUNCTION"
  ]
  edge [
    source 22
    target 29
    relation "HAS_FUNCTION"
  ]
  edge [
    source 31
    target 32
    relation "HAS_FUNCTION"
  ]
  edge [
    source 31
    target 33
    relation "HAS_FUNCTION"
  ]
  edge [
    source 31
    target 34
    relation "HAS_FUNCTION"
  ]
  edge [
    source 31
    target 35
    relation "HAS_FUNCTION"
  ]
  edge [
    source 36
    target 37
    relation "HAS_FUNCTION"
  ]
  edge [
    source 36
    target 38
    relation "HAS_FUNCTION"
  ]
  edge [
    source 36
    target 39
    relation "HAS_FUNCTION"
  ]
]
