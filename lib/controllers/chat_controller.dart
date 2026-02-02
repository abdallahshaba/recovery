import 'package:flutter/material.dart';
import 'package:recovery_companion/models/chat_message.dart';
import 'package:recovery_companion/services/database_service.dart';
import 'package:uuid/uuid.dart';

class ChatController extends ChangeNotifier {
  final DatabaseService _db = DatabaseService();
  List<ChatMessageModel> _messages = [];
  bool _isLoading = false;
  
  List<ChatMessageModel> get messages => _messages;
  bool get isLoading => _isLoading;
  
  Future<void> loadMessages(String userId, String otherUserId) async {
    _isLoading = true;
    notifyListeners();
    
    _messages = await _db.getChatMessages(userId, otherUserId);
    
    _isLoading = false;
    notifyListeners();
  }
  
  Future<bool> sendMessage({
    required String senderId,
    required String senderName,
    required String receiverId,
    required String message,
  }) async {
    const uuid = Uuid();
    final chatMessage = ChatMessageModel(
      id: uuid.v4(),
      senderId: senderId,
      senderName: senderName,
      receiverId: receiverId,
      message: message,
      timestamp: DateTime.now(),
    );
    
    final success = await _db.insertChatMessage(chatMessage);
    
    if (success) {
      _messages.insert(0, chatMessage);
      notifyListeners();
    }
    
    return success;
  }
}