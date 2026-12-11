          else ...products.map((doc) {
            final item = doc.data(); final photo = _normalizeImageUrl((item['imageUrl'] ?? '').toString());
            final price = item['price'];
            final priceLabel = price is num ? 'Rp ${price.toStringAsFixed(0)}' : 'Harga belum diatur';
            return Card(
              elevation: 0,
              margin: const EdgeInsets.only(top: 10),
              child: ListTile(
                contentPadding: const EdgeInsets.all(10),
                leading: SizedBox(
                  width: 64,
                  height: 64,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: photo.isEmpty
                        ? Container(
                            color: const Color(0xFFE4F1E8),
                            child: const Icon(Icons.fastfood, color: Color(0xFF167447)),
                          )
                        : CachedNetworkImage(imageUrl: photo, fit: BoxFit.cover),
                  ),
                ),
                title: Text(
                  (item['name'] ?? 'Menu').toString(),
                  style: const TextStyle(fontWeight: FontWeight.w900),
                ),
                subtitle: Text(
                  (item['description'] ?? '').toString(),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                trailing: Text(
                  priceLabel,
                  style: const TextStyle(
                    color: Color(0xFF167447),
                    fontWeight: FontWeight.w900,
                  ),
                ),
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => KalaparProductPage(
                      productId: doc.id,
                      product: {
                        ...item,
                        'storeName': name,
                        'ownerUid': store['ownerUid'] ?? '',
                      },
                    ),
                  ),
                ),
              ),
            );
          }),
