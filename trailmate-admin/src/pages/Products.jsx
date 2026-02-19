import { useEffect, useState } from 'react';
import { Plus, Eye, EyeOff } from 'lucide-react';
import api from '../api';
import DataTable from '../components/DataTable';
import Modal from '../components/Modal';
import ConfirmDialog from '../components/ConfirmDialog';
import { useLang } from '../context/LangContext';

const emptyForm = {
  name: '', brand: '', price: '', originalPrice: '', category: '', condition: 'New',
  rating: '', reviews: '', imageUrl: '', aiRecommendation: '',
  sellerName: '', sellerType: '', sellerLocation: '', sellerRating: '', features: '',
};

export default function Products() {
  const { t } = useLang();
  const [products, setProducts] = useState([]);
  const [loading, setLoading] = useState(true);
  const [modalOpen, setModalOpen] = useState(false);
  const [editing, setEditing] = useState(null);
  const [form, setForm] = useState(emptyForm);
  const [deleting, setDeleting] = useState(null);

  const columns = [
    { key: 'id', label: t('products.colId') },
    { key: 'name', label: t('products.colName') },
    { key: 'brand', label: t('products.colBrand') },
    { key: 'price', label: t('products.colPrice'), render: (row) => row.price != null ? `$${row.price.toFixed(2)}` : '—' },
    { key: 'category', label: t('products.colCategory') },
    {
      key: 'condition',
      label: t('products.colCondition'),
      render: (row) => {
        const colors = { New: 'bg-green-100 text-green-700', 'Like New': 'bg-blue-100 text-blue-700', Used: 'bg-yellow-100 text-yellow-700' };
        return (
          <span className={`px-2 py-0.5 rounded-full text-xs font-medium ${colors[row.condition] || 'bg-gray-100 text-gray-700'}`}>
            {row.condition || '—'}
          </span>
        );
      },
    },
    {
      key: 'published',
      label: t('products.colStatus'),
      render: (row) => (
        <span className={`px-2 py-0.5 rounded-full text-xs font-medium ${row.published === false ? 'bg-yellow-100 text-yellow-700' : 'bg-green-100 text-green-700'}`}>
          {row.published === false ? t('common.draft') : t('common.published')}
        </span>
      ),
    },
  ];

  useEffect(() => { loadProducts(); }, []);

  async function loadProducts() {
    try {
      const res = await api.get('/admin/products');
      setProducts(res.data);
    } catch (err) {
      console.error('Failed to load products:', err);
    } finally {
      setLoading(false);
    }
  }

  function openCreate() {
    setEditing(null);
    setForm(emptyForm);
    setModalOpen(true);
  }

  function openEdit(product) {
    setEditing(product);
    setForm({
      name: product.name || '',
      brand: product.brand || '',
      price: product.price != null ? String(product.price) : '',
      originalPrice: product.originalPrice != null ? String(product.originalPrice) : '',
      category: product.category || '',
      condition: product.condition || 'New',
      rating: product.rating != null ? String(product.rating) : '',
      reviews: product.reviews != null ? String(product.reviews) : '',
      imageUrl: product.imageUrl || '',
      aiRecommendation: product.aiRecommendation || '',
      sellerName: product.sellerName || '',
      sellerType: product.sellerType || '',
      sellerLocation: product.sellerLocation || '',
      sellerRating: product.sellerRating != null ? String(product.sellerRating) : '',
      features: (product.features || []).join(', '),
    });
    setModalOpen(true);
  }

  async function handleSave() {
    const payload = {
      ...form,
      price: form.price ? parseFloat(form.price) : null,
      originalPrice: form.originalPrice ? parseFloat(form.originalPrice) : null,
      rating: form.rating ? parseFloat(form.rating) : null,
      reviews: form.reviews ? parseInt(form.reviews) : null,
      sellerRating: form.sellerRating ? parseFloat(form.sellerRating) : null,
      features: form.features ? form.features.split(',').map((f) => f.trim()).filter(Boolean) : [],
    };
    try {
      if (editing) {
        await api.put(`/products/${editing.id}`, payload);
      } else {
        await api.post('/products', payload);
      }
      setModalOpen(false);
      loadProducts();
    } catch (err) {
      console.error('Failed to save product:', err);
    }
  }

  async function handleTogglePublished(product) {
    try {
      await api.put(`/products/${product.id}`, { ...product, published: !product.published });
      loadProducts();
    } catch (err) {
      console.error('Failed to toggle publish status:', err);
    }
  }

  async function handleDelete() {
    try {
      await api.delete(`/products/${deleting.id}`);
      setDeleting(null);
      loadProducts();
    } catch (err) {
      console.error('Failed to delete product:', err);
    }
  }

  function field(key, label, type = 'text') {
    return (
      <div key={key}>
        <label className="block text-sm font-medium text-gray-700 mb-1">{label}</label>
        {type === 'select' ? (
          <select
            value={form[key]}
            onChange={(e) => setForm({ ...form, [key]: e.target.value })}
            className="w-full px-3 py-2 border border-gray-300 rounded-lg text-sm focus:outline-none focus:ring-2 focus:ring-emerald-500"
          >
            {['New', 'Like New', 'Used'].map((c) => (
              <option key={c} value={c}>{c}</option>
            ))}
          </select>
        ) : (
          <input
            type={type}
            value={form[key]}
            onChange={(e) => setForm({ ...form, [key]: e.target.value })}
            className="w-full px-3 py-2 border border-gray-300 rounded-lg text-sm focus:outline-none focus:ring-2 focus:ring-emerald-500"
          />
        )}
      </div>
    );
  }

  if (loading) {
    return <div className="flex items-center justify-center h-64 text-gray-400">{t('common.loading')}</div>;
  }

  return (
    <div>
      <div className="flex items-center justify-between mb-6">
        <h2 className="text-2xl font-bold text-gray-900">{t('products.title')}</h2>
        <button
          onClick={openCreate}
          className="inline-flex items-center gap-2 px-4 py-2 text-sm font-medium text-white bg-emerald-600 rounded-lg hover:bg-emerald-700 transition-colors"
        >
          <Plus size={16} /> {t('products.add')}
        </button>
      </div>

      <DataTable
        columns={columns}
        data={products}
        onEdit={openEdit}
        onDelete={(row) => setDeleting(row)}
        searchPlaceholder={t('products.search')}
        extraActions={(row) => (
          <button
            onClick={() => handleTogglePublished(row)}
            className={`p-1.5 rounded-lg transition-colors ${
              row.published === false
                ? 'hover:bg-green-50 text-green-600'
                : 'hover:bg-yellow-50 text-yellow-600'
            }`}
            title={row.published === false ? t('common.publish') : t('common.unpublish')}
          >
            {row.published === false ? <Eye size={16} /> : <EyeOff size={16} />}
          </button>
        )}
      />

      <Modal open={modalOpen} title={editing ? t('products.editProduct') : t('products.createProduct')} onClose={() => setModalOpen(false)}>
        <div className="space-y-4">
          <div className="grid grid-cols-2 gap-4">
            {field('name', t('products.fieldName'))}
            {field('brand', t('products.fieldBrand'))}
          </div>
          <div className="grid grid-cols-2 gap-4">
            {field('price', t('products.fieldPrice'), 'number')}
            {field('originalPrice', t('products.fieldOriginalPrice'), 'number')}
          </div>
          <div className="grid grid-cols-2 gap-4">
            {field('category', t('products.fieldCategory'))}
            {field('condition', t('products.fieldCondition'), 'select')}
          </div>
          <div className="grid grid-cols-2 gap-4">
            {field('rating', t('products.fieldRating'), 'number')}
            {field('reviews', t('products.fieldReviews'), 'number')}
          </div>
          {field('imageUrl', t('products.fieldImageUrl'))}
          <h4 className="text-sm font-semibold text-gray-700 pt-2">{t('products.sellerInfo')}</h4>
          <div className="grid grid-cols-2 gap-4">
            {field('sellerName', t('products.fieldSellerName'))}
            {field('sellerType', t('products.fieldSellerType'))}
          </div>
          <div className="grid grid-cols-2 gap-4">
            {field('sellerLocation', t('products.fieldSellerLocation'))}
            {field('sellerRating', t('products.fieldSellerRating'), 'number')}
          </div>
          {field('features', t('products.fieldFeatures'))}
          <div className="flex justify-end gap-3 pt-2">
            <button onClick={() => setModalOpen(false)} className="px-4 py-2 text-sm font-medium text-gray-700 bg-gray-100 rounded-lg hover:bg-gray-200">{t('common.cancel')}</button>
            <button onClick={handleSave} className="px-4 py-2 text-sm font-medium text-white bg-emerald-600 rounded-lg hover:bg-emerald-700">{t('common.save')}</button>
          </div>
        </div>
      </Modal>

      <ConfirmDialog
        open={!!deleting}
        title={t('products.deleteProduct')}
        message={t('products.deleteMessage', { name: deleting?.name })}
        onConfirm={handleDelete}
        onCancel={() => setDeleting(null)}
      />
    </div>
  );
}
