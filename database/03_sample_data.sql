-- ============================================================
-- SAMPLE DATA
-- ============================================================

-- Admin user  (password: Admin@123 - BCrypt)
INSERT INTO users (name, email, password, role) VALUES
('Admin User', 'admin@canteen.com', '$2a$10$pInGXH7HGd0D4ZsM0s1TFeFz5K3JvlMoePHzBuqMDPsPNEecr7j4a', 'ADMIN')
ON CONFLICT (email) DO NOTHING;

-- Regular user (password: User@123 - BCrypt)
INSERT INTO users (name, email, password, role) VALUES
('John Doe', 'john@example.com', '$2a$10$0RGTj8KDXaJqcsAtbR8zbO0HfPLPKrIOgMmjWn3mTttujKkkQToXW', 'USER')
ON CONFLICT (email) DO NOTHING;

-- Menu Items
INSERT INTO menu_items (name, description, price, category, image_url, available) VALUES
('Veg Burger',       'Crispy veggie patty with fresh veggies',          80.00,  'VEG',     'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?w=400', 1),
('Chicken Sandwich', 'Grilled chicken with mayo and lettuce',           120.00, 'NON_VEG', 'https://images.unsplash.com/photo-1553979459-d2229ba7433b?w=400', 1),
('Masala Dosa',      'Crispy dosa with spiced potato filling',          70.00,  'VEG',     'https://images.unsplash.com/photo-1630383249896-424e482df921?w=400', 1),
('Cold Coffee',      'Chilled coffee with milk and ice cream',          60.00,  'DRINKS',  'https://images.unsplash.com/photo-1461023058943-07fcbe16d735?w=400', 1),
('Samosa (2 pcs)',   'Crispy fried pastry with spiced filling',         30.00,  'SNACKS',  'https://images.unsplash.com/photo-1601050690597-df0568f70950?w=400', 1),
('Paneer Tikka',     'Marinated paneer grilled to perfection',          150.00, 'VEG',     'https://images.unsplash.com/photo-1567188040759-fb8a883dc6d8?w=400', 1),
('Chicken Biryani',  'Aromatic basmati rice with spiced chicken',       180.00, 'NON_VEG', 'https://images.unsplash.com/photo-1563379091339-03b21ab4a4f8?w=400', 1),
('Mango Lassi',      'Refreshing yogurt-based mango drink',             50.00,  'DRINKS',  'https://images.unsplash.com/photo-1571091718767-18b5b1457add?w=400', 1),
('Gulab Jamun',      'Soft milk-solid dumplings in sugar syrup',        40.00,  'DESSERTS','https://images.unsplash.com/photo-1666195966573-f8e5e5e5e5e5?w=400', 1),
('French Fries',     'Golden crispy fries with dipping sauce',          60.00,  'SNACKS',  'https://images.unsplash.com/photo-1573080496219-bb080dd4f877?w=400', 1);
