import { useEffect, useState } from 'react';
import { Plus, Users, Eye, EyeOff } from 'lucide-react';
import api from '../api';
import DataTable from '../components/DataTable';
import Modal from '../components/Modal';
import ConfirmDialog from '../components/ConfirmDialog';
import { useLang } from '../context/LangContext';

const emptyForm = {
  title: '', trailName: '', date: '', time: '', difficulty: 'Moderate',
  currentParticipants: '0', maxParticipants: '', imageUrl: '', tags: '',
};

export default function GroupHikes() {
  const { t } = useLang();
  const [hikes, setHikes] = useState([]);
  const [loading, setLoading] = useState(true);
  const [modalOpen, setModalOpen] = useState(false);
  const [editing, setEditing] = useState(null);
  const [form, setForm] = useState(emptyForm);
  const [deleting, setDeleting] = useState(null);
  const [participants, setParticipants] = useState({});

  const columns = [
    { key: 'id', label: t('groupHikes.colId') },
    { key: 'title', label: t('groupHikes.colTitle') },
    { key: 'trailName', label: t('groupHikes.colTrail') },
    { key: 'date', label: t('groupHikes.colDate') },
    { key: 'time', label: t('groupHikes.colTime') },
    {
      key: 'difficulty',
      label: t('groupHikes.colDifficulty'),
      render: (row) => {
        const colors = { Easy: 'bg-green-100 text-green-700', Moderate: 'bg-yellow-100 text-yellow-700', Hard: 'bg-red-100 text-red-700' };
        return (
          <span className={`px-2 py-0.5 rounded-full text-xs font-medium ${colors[row.difficulty] || 'bg-gray-100 text-gray-700'}`}>
            {row.difficulty || '—'}
          </span>
        );
      },
    },
    {
      key: 'participants',
      label: t('groupHikes.colParticipants'),
      render: (row) => `${row.currentParticipants || 0} / ${row.maxParticipants || '—'}`,
    },
    {
      key: 'published',
      label: t('groupHikes.colStatus'),
      render: (row) => (
        <span className={`px-2 py-0.5 rounded-full text-xs font-medium ${row.published === false ? 'bg-yellow-100 text-yellow-700' : 'bg-green-100 text-green-700'}`}>
          {row.published === false ? t('common.draft') : t('common.published')}
        </span>
      ),
    },
  ];

  useEffect(() => { loadHikes(); }, []);

  async function loadHikes() {
    try {
      const res = await api.get('/admin/group-hikes');
      setHikes(res.data);
    } catch (err) {
      console.error('Failed to load group hikes:', err);
    } finally {
      setLoading(false);
    }
  }

  async function loadParticipants(hikeId) {
    if (participants[hikeId]) return;
    try {
      const res = await api.get(`/group-hikes/${hikeId}/participants`);
      setParticipants((prev) => ({ ...prev, [hikeId]: res.data }));
    } catch (err) {
      console.error('Failed to load participants:', err);
      setParticipants((prev) => ({ ...prev, [hikeId]: [] }));
    }
  }

  function openCreate() {
    setEditing(null);
    setForm(emptyForm);
    setModalOpen(true);
  }

  function openEdit(hike) {
    setEditing(hike);
    setForm({
      title: hike.title || '',
      trailName: hike.trailName || '',
      date: hike.date || '',
      time: hike.time || '',
      difficulty: hike.difficulty || 'Moderate',
      currentParticipants: hike.currentParticipants != null ? String(hike.currentParticipants) : '0',
      maxParticipants: hike.maxParticipants != null ? String(hike.maxParticipants) : '',
      imageUrl: hike.imageUrl || '',
      tags: (hike.tags || []).join(', '),
    });
    setModalOpen(true);
  }

  async function handleSave() {
    const payload = {
      ...form,
      currentParticipants: form.currentParticipants ? parseInt(form.currentParticipants) : 0,
      maxParticipants: form.maxParticipants ? parseInt(form.maxParticipants) : null,
      tags: form.tags ? form.tags.split(',').map((tag) => tag.trim()).filter(Boolean) : [],
    };
    try {
      if (editing) {
        await api.put(`/group-hikes/${editing.id}`, payload);
      } else {
        await api.post('/group-hikes', payload);
      }
      setModalOpen(false);
      loadHikes();
    } catch (err) {
      console.error('Failed to save group hike:', err);
    }
  }

  async function handleTogglePublished(hike) {
    try {
      await api.put(`/group-hikes/${hike.id}`, { ...hike, published: !hike.published });
      loadHikes();
    } catch (err) {
      console.error('Failed to toggle publish status:', err);
    }
  }

  async function handleDelete() {
    try {
      await api.delete(`/group-hikes/${deleting.id}`);
      setDeleting(null);
      loadHikes();
    } catch (err) {
      console.error('Failed to delete group hike:', err);
    }
  }

  function expandRow(hike) {
    if (!participants[hike.id]) {
      loadParticipants(hike.id);
      return <p className="text-sm text-gray-400">{t('groupHikes.loadingParticipants')}</p>;
    }
    const list = participants[hike.id];
    if (list.length === 0) {
      return <p className="text-sm text-gray-400">{t('groupHikes.noParticipants')}</p>;
    }
    return (
      <div>
        <h4 className="text-sm font-semibold text-gray-700 mb-2 flex items-center gap-1">
          <Users size={14} /> {t('groupHikes.participants')} ({list.length})
        </h4>
        <div className="grid grid-cols-2 sm:grid-cols-3 gap-2">
          {list.map((p) => (
            <div key={p.id} className="text-sm bg-white rounded-lg px-3 py-2 border border-gray-200">
              <span className="font-medium">{p.userName || `User #${p.userId}`}</span>
              <span className="text-gray-400 text-xs ml-2">{p.joinedAt ? new Date(p.joinedAt).toLocaleDateString() : ''}</span>
            </div>
          ))}
        </div>
      </div>
    );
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
        <h2 className="text-2xl font-bold text-gray-900">{t('groupHikes.title')}</h2>
        <button
          onClick={openCreate}
          className="inline-flex items-center gap-2 px-4 py-2 text-sm font-medium text-white bg-emerald-600 rounded-lg hover:bg-emerald-700 transition-colors"
        >
          <Plus size={16} /> {t('groupHikes.add')}
        </button>
      </div>

      <DataTable
        columns={columns}
        data={hikes}
        onEdit={openEdit}
        onDelete={(row) => setDeleting(row)}
        searchPlaceholder={t('groupHikes.search')}
        expandRow={expandRow}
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

      <Modal open={modalOpen} title={editing ? t('groupHikes.editHike') : t('groupHikes.createHike')} onClose={() => setModalOpen(false)}>
        <div className="space-y-4">
          {field('title', t('groupHikes.fieldTitle'))}
          {field('trailName', t('groupHikes.fieldTrailName'))}
          <div className="grid grid-cols-2 gap-4">
            {field('date', t('groupHikes.fieldDate'), 'date')}
            {field('time', t('groupHikes.fieldTime'))}
          </div>
          {field('difficulty', t('groupHikes.fieldDifficulty'), 'select')}
          <div className="grid grid-cols-2 gap-4">
            {field('currentParticipants', t('groupHikes.fieldCurrentParticipants'), 'number')}
            {field('maxParticipants', t('groupHikes.fieldMaxParticipants'), 'number')}
          </div>
          {field('imageUrl', t('groupHikes.fieldImageUrl'))}
          {field('tags', t('groupHikes.fieldTags'))}
          <div className="flex justify-end gap-3 pt-2">
            <button onClick={() => setModalOpen(false)} className="px-4 py-2 text-sm font-medium text-gray-700 bg-gray-100 rounded-lg hover:bg-gray-200">{t('common.cancel')}</button>
            <button onClick={handleSave} className="px-4 py-2 text-sm font-medium text-white bg-emerald-600 rounded-lg hover:bg-emerald-700">{t('common.save')}</button>
          </div>
        </div>
      </Modal>

      <ConfirmDialog
        open={!!deleting}
        title={t('groupHikes.deleteHike')}
        message={t('groupHikes.deleteMessage', { name: deleting?.title })}
        onConfirm={handleDelete}
        onCancel={() => setDeleting(null)}
      />
    </div>
  );
}
