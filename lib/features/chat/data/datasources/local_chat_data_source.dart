import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import '../models/chat_contact_model.dart';
import '../models/message_model.dart';

abstract class LocalChatDataSource {
  Future<List<ChatContactModel>> getContacts();
  Future<List<MessageModel>> getMessages(String contactId);
  Future<void> saveMessage(MessageModel message);
}

class LocalChatDataSourceImpl implements LocalChatDataSource {
  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('chat_app.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(path, version: 1, onCreate: _createDB);
  }

  Future<void> _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE contacts(
        id TEXT PRIMARY KEY,
        name TEXT,
        avatarUrl TEXT,
        lastMessage TEXT,
        time INTEGER,
        unreadCount INTEGER,
        isOnline INTEGER
      )
    ''');

    await db.execute('''
      CREATE TABLE messages(
        id TEXT PRIMARY KEY,
        senderId TEXT,
        receiverId TEXT,
        content TEXT,
        timestamp INTEGER,
        isRead INTEGER
      )
    ''');

    await _seedData(db);
  }

  Future<void> _seedData(Database db) async {
    final now = DateTime.now().millisecondsSinceEpoch;
    // Fix the time to match roughly "Oct 2" feel or just rely on formatted string logic later.
    // For now, simple recent timestamps.

    final contacts = [
      ChatContactModel(
        id: '1',
        name: 'John Doe',
        avatarUrl:
            'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=400&h=400&fit=crop',
        lastMessage: 'Hi how are you?',
        time: DateTime.fromMillisecondsSinceEpoch(now - 100000),
        unreadCount: 2,
        isOnline: true,
      ),
      ChatContactModel(
        id: '2',
        name: 'Michal',
        avatarUrl:
            'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=400&h=400&fit=crop',
        lastMessage: 'I am going out bro',
        time: DateTime.fromMillisecondsSinceEpoch(now - 200000),
        unreadCount: 5,
        isOnline: false,
      ),
      ChatContactModel(
        id: '3',
        name: 'My Love',
        avatarUrl:
            'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=400&h=400&fit=crop',
        lastMessage: 'What are you doing darling',
        time: DateTime.fromMillisecondsSinceEpoch(now - 300000),
        unreadCount: 0,
        isOnline: true,
      ),
      ChatContactModel(
        id: '4',
        name: 'Shamus',
        avatarUrl:
            'https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?w=400&h=400&fit=crop',
        lastMessage: 'Hi how are you?',
        time: DateTime.fromMillisecondsSinceEpoch(now - 400000),
        unreadCount: 0,
        isOnline: false,
      ),
      ChatContactModel(
        id: '5',
        name: 'Aliesa sham',
        avatarUrl:
            'https://images.unsplash.com/photo-1517841905240-472988babdf9?w=400&h=400&fit=crop',
        lastMessage: 'Hi how are you?',
        time: DateTime.fromMillisecondsSinceEpoch(now - 500000),
        unreadCount: 0,
        isOnline: false,
      ),
      ChatContactModel(
        id: '6',
        name: 'Klerence',
        avatarUrl:
            'https://images.unsplash.com/photo-1544005313-94ddf0286df2?w=400&h=400&fit=crop',
        lastMessage: 'See you tomorrow!',
        time: DateTime.fromMillisecondsSinceEpoch(now - 600000),
        unreadCount: 0,
        isOnline: true,
      ),
    ];

    for (var contact in contacts) {
      await db.insert('contacts', contact.toMap());
      // Also seed some messages for them if needed
    }
  }

  @override
  Future<List<ChatContactModel>> getContacts() async {
    final db = await database;
    final result = await db.query('contacts', orderBy: 'time DESC');
    return result.map((json) => ChatContactModel.fromMap(json)).toList();
  }

  @override
  Future<List<MessageModel>> getMessages(String contactId) async {
    final db = await database;
    final result = await db.query(
      'messages',
      where: 'senderId = ? OR receiverId = ?',
      whereArgs: [contactId, contactId],
      orderBy: 'timestamp ASC',
    );
    return result.map((json) => MessageModel.fromMap(json)).toList();
  }

  @override
  Future<void> saveMessage(MessageModel message) async {
    final db = await database;
    await db.insert('messages', message.toMap());

    // Update contact's last message
    // Determine the contact ID (the other person)
    String contactId = message.senderId == 'me'
        ? message.receiverId
        : message.senderId;

    // In a real app we'd fetch the contact, update, and save.
    // For simplicity, we just run an update query.
    await db.update(
      'contacts',
      {
        'lastMessage': message.content,
        'time': message.timestamp.millisecondsSinceEpoch,
        // If simulated incoming (sender != me), increment unread?
        // simple logic for now.
      },
      where: 'id = ?',
      whereArgs: [contactId],
    );
  }
}
