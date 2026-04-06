import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import '../models/product_model.dart';

class FirestoreService {
  FirebaseFirestore? _firestoreInstance;
  FirebaseStorage? _storageInstance;
  bool _isFirebaseInitialized = false;

  FirestoreService() {
    try {
      if (Firebase.apps.isNotEmpty) {
        _firestoreInstance = FirebaseFirestore.instance;
        _storageInstance = FirebaseStorage.instance;
        _isFirebaseInitialized = true;
      }
    } catch (e) {
      debugPrint("FirestoreService: Firebase not ready, using Mock mode. $e");
      _isFirebaseInitialized = false;
    }
  }

  // Local Mock Data for Demo (Static to persist across screen navigation)
  static final List<Product> _mockProducts = [];

  // Upload image to Firebase Storage (or return placeholder if mock)
  Future<String> uploadImage(File imageFile) async {
    if (_isFirebaseInitialized && _storageInstance != null) {
      try {
        String fileName = DateTime.now().millisecondsSinceEpoch.toString();
        Reference ref = _storageInstance!.ref().child('product_images').child(fileName);
        UploadTask uploadTask = ref.putFile(imageFile);
        TaskSnapshot snapshot = await uploadTask;
        return await snapshot.ref.getDownloadURL();
      } catch (e) {
        debugPrint("Upload failed, using placeholder: $e");
        return 'https://images.unsplash.com/photo-1542291026-7eec264c27ff?auto=format&fit=crop&q=80&w=400';
      }
    } else {
      return 'https://images.unsplash.com/photo-1542291026-7eec264c27ff?auto=format&fit=crop&q=80&w=400';
    }
  }

  // Add Product to Firestore (or Mock Store)
  Future<void> addProduct(Product product) async {
    if (_isFirebaseInitialized && _firestoreInstance != null) {
      try {
        await _firestoreInstance!.collection('products').add(product.toMap());
      } catch (e) {
        debugPrint("AddProduct failed, using Mock: $e");
        _addToMock(product);
      }
    } else {
      _addToMock(product);
    }
  }

  void _addToMock(Product product) {
    _mockProducts.add(product.copyWith(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      createdAt: DateTime.now(),
    ));
    debugPrint("FirestoreService: Added to Mock Store (Total: ${_mockProducts.length})");
  }

  // Get Products Stream
  Stream<List<Product>> getProducts() {
    if (_isFirebaseInitialized && _firestoreInstance != null) {
      return _firestoreInstance!
          .collection('products')
          .orderBy('createdAt', descending: true)
          .snapshots()
          .map((snapshot) {
        return snapshot.docs.map((doc) => Product.fromMap(doc.data(), doc.id)).toList();
      });
    } else {
      // Mock Stream: Emits the current list every time it changes or periodically
      return Stream.periodic(const Duration(seconds: 1), (_) => _mockProducts.reversed.toList()).asBroadcastStream();
    }
  }

  // Seed Dummy Data for Demo
  Future<void> seedDummyData() async {
    final List<Product> dummyProducts = [
      Product(
        title: 'iPhone 15 Pro',
        description: 'Latest Apple iPhone with Titanium design.',
        price: 999.0,
        category: 'Electronics',
        imageUrl: 'https://images.unsplash.com/photo-1695048133142-1a20484d2569?auto=format&fit=crop&q=80&w=400',
      ),
      Product(
        title: 'Nike Air Max',
        description: 'Comfortable and stylish sneakers.',
        price: 120.0,
        category: 'Fashion',
        imageUrl: 'https://images.unsplash.com/photo-1542291026-7eec264c27ff?auto=format&fit=crop&q=80&w=400',
      ),
      Product(
        title: 'Modern Desk Lamp',
        description: 'Minimalist lamp for your workspace.',
        price: 45.0,
        category: 'Home',
        imageUrl: 'https://images.unsplash.com/photo-1534073828943-f801091bb18c?auto=format&fit=crop&q=80&w=400',
      ),
      Product(
        title: 'Yoga Mat',
        description: 'Eco-friendly non-slip yoga mat.',
        price: 25.0,
        category: 'Sports',
        imageUrl: 'https://images.unsplash.com/photo-1592432676556-26922579b294?auto=format&fit=crop&q=80&w=400',
      ),
      Product(
        title: 'Sony WH-1000XM5',
        description: 'Industry-leading noise canceling headphones.',
        price: 349.0,
        category: 'Electronics',
        imageUrl: 'https://images.unsplash.com/photo-1618366712010-f4ae9c647dcb?auto=format&fit=crop&q=80&w=400',
      ),
    ];

    for (var product in dummyProducts) {
      await addProduct(product);
    }
  }
}
