class MockCartItem {
  final String id;
  final String name;
  final String imageUrl;
  final String size;
  final String color;
  final int quantity;
  final int price;
  final bool isSelected;

  const MockCartItem({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.size,
    required this.color,
    required this.quantity,
    required this.price,
    this.isSelected = true,
  });
  // Hàm này giúp tạo bản sao mới với số lượng mới
  MockCartItem copyWith({int? quantity, bool? isSelected}) {
    return MockCartItem(
      id: id,
      name: name,
      imageUrl: imageUrl,
      price: price,
      size: size,
      color: color,
      quantity: quantity ?? this.quantity,
      isSelected: isSelected ?? this.isSelected,
    );
  }
}

const mockCartItems = [
  MockCartItem(
    id: '1',
    name: 'Áo thun nam basicsdasd asdsdsa wsdsdsd ',
    imageUrl: 'https://images.unsplash.com/photo-1521572163474-6864f9cf17ab',
    size: 'M',
    color: "black",
    quantity: 1,
    price: 120000,
    isSelected: true,
  ),
  MockCartItem(
    id: '2',
    name: 'Áo khoác hoodie',
    imageUrl: 'https://images.unsplash.com/photo-1520975916090-3105956dac38',
    size: 'L',
    color: "red",
    quantity: 2,
    price: 350000,
    isSelected: false,
  ),
  MockCartItem(
    id: '3',
    name: 'Quần jean slimfit',
    imageUrl: 'https://images.unsplash.com/photo-1541099649105-f69ad21f3246',
    size: 'L',
    color: "blue",
    quantity: 1,
    price: 420000,
    isSelected: true,
  ),
];
