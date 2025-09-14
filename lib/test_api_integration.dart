import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'data/datasources/remote_datasource.dart';
import 'data/models/product_model.dart';
/// Test class to verify Firebase Firestore integration
class FirebaseIntegrationTest {
  static final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  static final RemoteDataSource _remoteDataSource = RemoteDataSourceImpl(firestore: _firestore);
  /// Test basic Firestore connectivity
  static Future<void> testBasicConnectivity() async {
    try {
      print('🔍 Testing basic Firestore connectivity...');
      
      // Add a test product
      await _firestore.collection('products').add({
        'title': 'Test Product',
        'description': 'A test product for connectivity',
        'price': 99.99,
        'category': 'test',
        'brand': 'TestBrand',
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      });
      
      final response = await _remoteDataSource.getProducts(limit: 1);
      print('✅ Firestore is accessible!');
      print('📊 Total products: ${response.total}');
      print('📊 Products in response: ${response.products.length}');
    } catch (e) {
      print('❌ Firestore connectivity failed: $e');
    }
  }

  /// Test getting products
  static Future<void> testGetProducts() async {
    try {
      print('\n🔍 Testing get products...');
      
      // Add sample products
      await _addSampleProducts();
      
      final response = await _remoteDataSource.getProducts(limit: 5);
      print('✅ Products fetched successfully!');
      print('📊 Total products: ${response.total}');
      print('📊 Products in response: ${response.products.length}');
      if (response.products.isNotEmpty) {
        print('📊 First product: ${response.products.first.title}');
      }
    } catch (e) {
      print('❌ Get products failed: $e');
    }
  }

  /// Test getting a single product
  static Future<void> testGetProductById() async {
    try {
      print('\n🔍 Testing get product by ID...');
      
      // Add a test product and get its ID
      final docRef = await _firestore.collection('products').add({
        'title': 'Test Product for ID',
        'description': 'A test product for ID testing',
        'price': 149.99,
        'category': 'test',
        'brand': 'TestBrand',
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      });
      
      final product = await _remoteDataSource.getProductById(docRef.id);
      print('✅ Product fetched successfully!');
      print('📊 Product title: ${product.title}');
      print('📊 Product price: \$${product.price}');
      print('📊 Product category: ${product.category}');
    } catch (e) {
      print('❌ Get product by ID failed: $e');
    }
  }

  /// Test searching products
  static Future<void> testSearchProducts() async {
    try {
      print('\n🔍 Testing search products...');
      
      // Add products with searchable content
      await _addSearchableProducts();
      
      final response = await _remoteDataSource.searchProducts(query: 'phone', limit: 3);
      print('✅ Search completed successfully!');
      print('📊 Search results: ${response.products.length}');
      for (var product in response.products) {
        print('📱 ${product.title} - \$${product.price}');
      }
    } catch (e) {
      print('❌ Search products failed: $e');
    }
  }

  /// Test getting categories
  static Future<void> testGetCategories() async {
    try {
      print('\n🔍 Testing get categories...');
      
      // Add products with different categories
      await _addProductsWithCategories();
      
      final categories = await _remoteDataSource.getCategories();
      print('✅ Categories fetched successfully!');
      print('📊 Total categories: ${categories.length}');
      print('📊 Categories: ${categories.take(5).toList()}');
    } catch (e) {
      print('❌ Get categories failed: $e');
    }
  }

  /// Test getting products by category
  static Future<void> testGetProductsByCategory() async {
    try {
      print('\n🔍 Testing get products by category...');
      
      final response = await _remoteDataSource.getProducts(
        category: 'electronics',
        limit: 3,
      );
      print('✅ Products by category fetched successfully!');
      print('📊 Electronics products: ${response.products.length}');
      for (var product in response.products) {
        print('📱 ${product.title} - \$${product.price}');
      }
    } catch (e) {
      print('❌ Get products by category failed: $e');
    }
  }

  /// Test sorting products
  static Future<void> testGetProductsSorted() async {
    try {
      print('\n🔍 Testing get sorted products...');
      
      final response = await _remoteDataSource.getProductsSorted(
        sortBy: 'price',
        order: 'asc',
        limit: 3,
      );
      print('✅ Sorted products fetched successfully!');
      print('📊 Products sorted by price (ascending):');
      for (var product in response.products) {
        print('💰 ${product.title} - \$${product.price}');
      }
    } catch (e) {
      print('❌ Get sorted products failed: $e');
    }
  }

  /// Test CRUD operations
  static Future<void> testCrudOperations() async {
    try {
      print('\n🔍 Testing CRUD operations...');
      
      // Test Add Product
      final now = DateTime.now();
      final newProduct = ProductModel(
        id: '',
        title: 'New Test Product',
        description: 'A new test product for CRUD testing',
        price: 199.99,
        discountPercentage: 10.0,
        rating: 4.5,
        stock: 50,
        brand: 'TestBrand',
        category: 'test',
        thumbnail: 'https://example.com/thumbnail.jpg',
        images: ['https://example.com/image1.jpg', 'https://example.com/image2.jpg'],
        createdAt: now,
        updatedAt: now,
      );
      
      final addedProduct = await _remoteDataSource.addProduct(newProduct);
      print('✅ Product added successfully!');
      print('📊 Added product ID: ${addedProduct.id}');
      print('📊 Added product title: ${addedProduct.title}');
      
      // Test Update Product
      final updatedProduct = ProductModel(
        id: addedProduct.id,
        title: 'Updated Test Product',
        description: 'An updated test product',
        price: 249.99,
        discountPercentage: 15.0,
        rating: 4.8,
        stock: 75,
        brand: 'TestBrand',
        category: 'test',
        thumbnail: 'https://example.com/thumbnail.jpg',
        images: ['https://example.com/image1.jpg', 'https://example.com/image2.jpg'],
        createdAt: now,
        updatedAt: now,
      );
      
      final result = await _remoteDataSource.updateProduct(updatedProduct);
      print('✅ Product updated successfully!');
      print('📊 Updated product title: ${result.title}');
      print('📊 Updated product price: \$${result.price}');
      
      // Test Delete Product
      await _remoteDataSource.deleteProduct(addedProduct.id);
      print('✅ Product deleted successfully!');
      
    } catch (e) {
      print('❌ CRUD operations failed: $e');
    }
  }

  /// Helper method to add sample products
  static Future<void> _addSampleProducts() async {
    final products = [
      {
        'title': 'iPhone 15',
        'description': 'Latest iPhone with advanced features',
        'price': 999.99,
        'category': 'smartphones',
        'brand': 'Apple',
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      },
      {
        'title': 'Samsung Galaxy S24',
        'description': 'Premium Android smartphone',
        'price': 899.99,
        'category': 'smartphones',
        'brand': 'Samsung',
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      },
      {
        'title': 'MacBook Pro',
        'description': 'Professional laptop for developers',
        'price': 1999.99,
        'category': 'laptops',
        'brand': 'Apple',
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      },
    ];

    for (final product in products) {
      await _firestore.collection('products').add(product);
    }
  }

  /// Helper method to add searchable products
  static Future<void> _addSearchableProducts() async {
    final products = [
      {
        'title': 'Smartphone Case',
        'description': 'Protective case for your phone',
        'price': 29.99,
        'category': 'accessories',
        'brand': 'Generic',
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      },
      {
        'title': 'Phone Charger',
        'description': 'Fast charging cable for phones',
        'price': 19.99,
        'category': 'accessories',
        'brand': 'Generic',
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      },
    ];

    for (final product in products) {
      await _firestore.collection('products').add(product);
    }
  }

  /// Helper method to add products with different categories
  static Future<void> _addProductsWithCategories() async {
    final products = [
      {
        'title': 'Gaming Laptop',
        'description': 'High-performance gaming laptop',
        'price': 1599.99,
        'category': 'laptops',
        'brand': 'ASUS',
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      },
      {
        'title': 'Wireless Headphones',
        'description': 'Noise-cancelling wireless headphones',
        'price': 299.99,
        'category': 'audio',
        'brand': 'Sony',
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      },
      {
        'title': 'Smart Watch',
        'description': 'Fitness tracking smartwatch',
        'price': 399.99,
        'category': 'wearables',
        'brand': 'Apple',
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      },
    ];

    for (final product in products) {
      await _firestore.collection('products').add(product);
    }
  }

  /// Run all tests
  static Future<void> runAllTests() async {
    print('🚀 Starting Firebase Firestore Integration Tests...\n');
    
    await testBasicConnectivity();
    await testGetProducts();
    await testGetProductById();
    await testSearchProducts();
    await testGetCategories();
    await testGetProductsByCategory();
    await testGetProductsSorted();
    await testCrudOperations();
    
    print('\n🎉 All tests completed!');
  }
}

/// Widget to run Firebase tests
class FirebaseTestWidget extends StatelessWidget {
  const FirebaseTestWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Firebase Integration Test'),
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.cloud,
              size: 64,
              color: Colors.orange,
            ),
            const SizedBox(height: 16),
            const Text(
              'Firebase Firestore Integration Test',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Tap the button below to test Firestore operations',
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 32),
            ElevatedButton.icon(
              onPressed: () async {
                await FirebaseIntegrationTest.runAllTests();
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Firebase tests completed! Check console for results.'),
                      backgroundColor: Colors.green,
                    ),
                  );
                }
              },
              icon: const Icon(Icons.play_arrow),
              label: const Text('Run Firebase Tests'),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                textStyle: const TextStyle(fontSize: 18),
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Check the console output for detailed test results',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey,
                fontStyle: FontStyle.italic,
              ),
            ),
          ],
        ),
      ),
    );
  }
}