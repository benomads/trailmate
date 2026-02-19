import { useEffect, useState } from 'react';
import { Plus, Eye, EyeOff } from 'lucide-react';
import api from '../api';
import DataTable from '../components/DataTable';
import Modal from '../components/Modal';
import ConfirmDialog from '../components/ConfirmDialog';
import { useLang } from '../context/LangContext';

const emptyForm = {
  name: '', location: '', difficulty: 'Moderate', distance: '', duration: '',
  rating: '', description: '', imageUrl: '', tags: '',
};

export default function Trails() {
  const { t } = useLang();
  const [trails, setTrails] = useState([]);
  const [loading, setLoading] = useState(true);
  const [modalOpen, setModalOpen] = useState(false);
  const [editing, setEditing] = useState(null);
  const [form, setForm] = useState(emptyForm);
  const [deleting, setDeleting] = useState(null);

  const columns = [
    { key: 'id', label: t('trails.colId') },
    { key: 'name', label: t('trails.colName') },
    { key: 'location', label: t('trails.colLocation') },
    {
      key: 'difficulty',
      label: t('trails.colDifficulty'),
      render: (row) => {
        const colors = { Easy: 'bg-green-100 text-green-700', Moderate: 'bg-yellow-100 text-yellow-700', Hard: 'bg-red-100 text-red-700' };
        return (
          <span className={`px-2 py-0.5 rounded-full text-xs font-medium ${colors[row.difficulty] || 'bg-gray-100 text-gray-700'}`}>
            {row.difficulty || '—'}
          </span>
        );
      },
    },
    { key: 'distance', label: t('trails.colDistance') },
    { key: 'rating', label: t('trails.colRating'), render: (row) => row.rating != null ? `${row.rating} / 5` : '—' },
    {
      key: 'published',
      label: t('trails.colStatus'),
      render: (row) => (
        <span className={`px-2 py-0.5 rounded-full text-xs font-medium ${row.published === false ? 'bg-yellow-100 text-yellow-700' : 'bg-green-100 text-green-700'}`}>
          {row.published === false ? t('common.draft') : t('common.published')}
        </span>
      ),
    },
  ];

  useEffect(() => { loadTrails(); }, []);

  async function loadTrails() {
    try {
      const res = await api.get('/admin/trails');
      setTrails(res.data);
    } catch (err) {
      console.error('Failed to load trails:', err);
    } finally {
      setLoading(false);
    }
  }

  function openCreate() {
    setEditing(null);
    setForm(emptyForm);
    setModalOpen(true);
  }

  function openEdit(trail) {
    setEditing(trail);
    setForm({
      name: trail.name || '',
      location: trail.location || '',
      difficulty: trail.difficulty || 'Moderate',
      distance: trail.distance || '',
      duration: trail.duration || '',
      rating: trail.rating != null ? String(trail.rating) : '',
      description: trail.description || '',
      imageUrl: trail.imageUrl || '',
      tags: (trail.tags || []).join(', '),
    });
    setModalOpen(true);
  }

  async function handleSave() {
    const payload = {
      ...form,
      rating: form.rating ? parseFloat(form.rating) : null,
      tags: form.tags ? form.tags.split(',').map((t) => t.trim()).filter(Boolean) : [],
    };
    try {
      if (editing) {
        await api.put(`/trails/${editing.id}`, payload);
      } else {
        await api.post('/trails', payload);
      }
      setModalOpen(false);
      loadTrails();
    } catch (err) {
      console.error('Failed to save trail:', err);
    }
  }

  async function handleTogglePublished(trail) {
    try {
      await api.put(`/trails/${trail.id}`, { ...trail, published: !trail.published });
      loadTrails();
    } catch (err) {
      console.error('Failed to toggle publish status:', err);
    }
  }

  async function handleDelete() {
    try {
      await api.delete(`/trails/${deleting.id}`);
      setDeleting(null);
      loadTrails();
    } catch (err) {
      console.error('Failed to delete trail:', err);
    }
  }

  function field(key, label, type = 'text') {
    return (
      <div key={key}>
        <label className="block text-sm font-medium text-gray-700 mb-1">{label}</label>
        {type === 'textarea' ? (
          <textarea
            value={form[key]}
            onChange={(e) => setForm({ ...form, [key]: e.target.value })}
            rows={3}
            className="w-full px-3 py-2 border border-gray-300 rounded-lg text-sm focus:outline-none focus:ring-2 focus:ring-emerald-500"
          />
        ) : type === 'select' ? (
          <select
            value={form[key]}
            onChange={(e) => setForm({ ...form, [key]: e.target.value })}
            className="w-full px-3 py-2 border border-gray-300 rounded-lg text-sm focus:outline-none focus:ring-2 focus:ring-emerald-500"
          >
            {['Easy', 'Moderate', 'Hard'].map((d) => (
              <option key={d} value={d}>{d}</option>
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
        <h2 className="text-2xl font-bold text-gray-900">{t('trails.title')}</h2>
        <button
          onClick={openCreate}
          className="inline-flex items-center gap-2 px-4 py-2 text-sm font-medium text-white bg-emerald-600 rounded-lg hover:bg-emerald-700 transition-colors"
        >
          <Plus size={16} /> {t('trails.add')}
        </button>
      </div>

      <DataTable
        columns={columns}
        data={trails}
        onEdit={openEdit}
        onDelete={(row) => setDeleting(row)}
        searchPlaceholder={t('trails.search')}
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

      <Modal open={modalOpen} title={editing ? t('trails.editTrail') : t('trails.createTrail')} onClose={() => setModalOpen(false)}>
        <div className="space-y-4">
          {field('name', t('trails.fieldName'))}
          {field('location', t('trails.fieldLocation'))}
          {field('difficulty', t('trails.fieldDifficulty'), 'select')}
          <div className="grid grid-cols-2 gap-4">
            {field('distance', t('trails.fieldDistance'))}
            {field('duration', t('trails.fieldDuration'))}
          </div>
          {field('rating', t('trails.fieldRating'), 'number')}
          {field('description', t('trails.fieldDescription'), 'textarea')}
          {field('imageUrl', t('trails.fieldImageUrl'))}
          {field('tags', t('trails.fieldTags'))}
          <div className="flex justify-end gap-3 pt-2">
            <button onClick={() => setModalOpen(false)} className="px-4 py-2 text-sm font-medium text-gray-700 bg-gray-100 rounded-lg hover:bg-gray-200">{t('common.cancel')}</button>
            <button onClick={handleSave} className="px-4 py-2 text-sm font-medium text-white bg-emerald-600 rounded-lg hover:bg-emerald-700">{t('common.save')}</button>
          </div>
        </div>
      </Modal>

      <ConfirmDialog
        open={!!deleting}
        title={t('trails.deleteTrail')}
        message={t('trails.deleteMessage', { name: deleting?.name })}
        onConfirm={handleDelete}
        onCancel={() => setDeleting(null)}
      />
    </div>
  );
}
