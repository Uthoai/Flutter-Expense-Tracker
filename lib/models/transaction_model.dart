class TransactionModel {
  final int? id;
  final String category;
  final String categoryItem;
  final double amount;
  final String? description;
  final String date;
  final String time;

  TransactionModel({
    this.id,
    required this.category,
    required this.categoryItem,
    required this.amount,
    this.description,
    required this.date,
    required this.time,
  });

  Map<String, dynamic> toMap(){
    return{
      'id': id,
      'category': category,
      'categoryItem': categoryItem,
      'amount': amount,
      'description': description,
      'date': date,
      'time': time,
    };
  }

  factory TransactionModel.fromMap(Map<String, dynamic> map){
    return TransactionModel(
      id: map['id'],
      category: map['category'],
      categoryItem: map['categoryItem'],
      amount: map['amount'],
      description: map['description'],
      date: map['date'],
      time: map['time'],
    );
  }

}

