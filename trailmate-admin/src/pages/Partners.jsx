import { useEffect, useState } from 'react';
import { Plus } from 'lucide-react';
import api from '../api';
import DataTable from '../components/DataTable';
import Modal from '../components/Modal';
import ConfirmDialog from '../components/ConfirmDialog';
import { useLang } from '../context/LangContext';

const emptyForm = {
  name: '', experience: 'Beginner', location: '', distance: '',
  avatar: '', sharedTrails: '', mutualFriends: '', preferredDifficulty: 'Moderate',
  verified: false, interests: '',
};

export default function Partners() {
  const { t } = useLang();
  const [partners, setPartners] = useState([]);
  const [loading, setLoading] = useState(true);
  const [modalOpen, setModalOpen] = useState(false);
  const [editing, setEditing] = useState(null);
  const [form, setForm] = useState(emptyForm);
  const [deleting, setDeleting] = useState(null);
  const [viewing, setViewing] = useState(null);

  const columns = [
    { key: 'id', label: t('partners.colId') },
    { key: 'name', label: t('partners.colName') },
    { key: 'experience', label: t('partners.colExperience') },
    { key: 'location', label: t('partners.colLocation') },
    { key: 'distance', label: t('partners.colDistance'), render: (row) => row.distance != null ? `${row.distance} km` : '—' },
    {
      key: 'verified',
      label: t('partners.colVerified'),
      render: (row) => (
        <span className={`px-2 py-0.5 rounded-full text-xs font-medium ${
          row.verified ? 'bg-green-100 text-green-700' : 'bg-gray-100 text-gray-700'
        }`}>
          {row.verified ? t('common.verified') : t('common.no')}
        </span>
      ),
    },
    { key: 'sharedTrails', label: t('partners.colSharedTrails'), render: (row) => row.sharedTrails ?? '—' },
  ];

  useEffect(() => { loadPartners(); }, []);

  async function loadPartners() {
    try {
      const res = await api.get('/partners');
      setPartners(res.data);
    } catch (err) {
      console.error('Failed to load partners:', err);
    } finally {
      setLoading(false);
    }
  }

  function openCreate() {
    setEditing(null);
    setForm(emptyForm);
    setModalOpen(true);
  }

  function openEdit(partner) {
    setEditing(partner);
    setForm({
      name: partner.name || '',
      experience: partner.experience || 'Beginner',
      location: partner.location || '',
      distance: partner.distance != null ? String(partner.distance) : '',
      avatar: partner.avatar || '',
      sharedTrails: partner.sharedTrails != null ? String(partner.sharedTrails) : '',
      mutualFriends: partner.mutualFriends != null ? String(partner.mutualFriends) : '',
      preferredDifficulty: partner.preferredDifficulty || 'Moderate',
      verified: partner.verified || false,
      interests: (partner.interests || []).join(', '),
    });
    setModalOpen(true);
  }

  async function handleSave() {
    const payload = {
      ...form,
      distance: form.distance ? parseFloat(form.distance) : null,
      sharedTrails: form.sharedTrails ? parseInt(form.sharedTrails) : null,
      mutualFriends: form.mutualFriends ? parseInt(form.mutualFriends) : null,
      interests: form.interests ? form.interests.split(',').map((i) => i.trim()).filter(Boolean) : [],
    };
    try {
      if (editing) {
        await api.put(`/partners/${editing.id}`, payload);
      } else {
        await api.post('/partners', payload);
      }
      setModalOpen(false);
      loadPartners();
    } catch (err) {
      console.error('Failed to save partner:', err);
    }
  }

  async function handleDelete() {
    try {
      await api.delete(`/partners/${deleting.id}`);
      setDeleting(null);
      loadPartners();
    } catch (err) {
      console.error('Failed to delete partner:', err);
    }
  }

  function field(key, label, type = 'text') {
    if (type === 'checkbox') {
      return (
        <div key={key} className="flex items-center gap-2">
          <input
            type="checkbox"
            checked={form[key]}
            onChange={(e) => setForm({ ...form, [key]: e.target.checked })}
            className="h-4 w-4 rounded border-gray-300 text-emerald-600 focus:ring-emerald-500"
          />
          <label className="text-sm font-medium text-gray-700">{label}</label>
        </div>
      );
    }
    return (
      <div key={key}>
        <label className="block text-sm font-medium text-gray-700 mb-1">{label}</label>
        {type === 'select-exp' ? (
          <select
            value={form[key]}
            onChange={(e) => setForm({ ...form, [key]: e.target.value })}
            className="w-full px-3 py-2 border border-gray-300 rounded-lg text-sm focus:outline-none focus:ring-2 focus:ring-emerald-500"
          >
            {['Beginner', 'Intermediate', 'Advanced', 'Expert'].map((d) => (
              <option key={d} value={d}>{d}</option>
            ))}
          </select>
        ) : type === 'select-diff' ? (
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
        <h2 className="text-2xl font-bold text-gray-900">{t('partners.title')}</h2>
        <button
          onClick={openCreate}
          className="inline-flex items-center gap-2 px-4 py-2 text-sm font-medium text-white bg-emerald-600 rounded-lg hover:bg-emerald-700 transition-colors"
        >
          <Plus size={16} /> {t('partners.add')}
        </button>
      </div>

      <DataTable
        columns={columns}
        data={partners}
        onView={(row) => setViewing(row)}
        onEdit={openEdit}
        onDelete={(row) => setDeleting(row)}
        searchPlaceholder={t('partners.search')}
      />

      <Modal open={!!viewing} title={t('partners.details')} onClose={() => setViewing(null)}>
        {viewing && (
          <div className="space-y-3 text-sm">
            <div><span className="font-medium text-gray-500">{t('partners.detailId')}:</span> {viewing.id}</div>
            <div><span className="font-medium text-gray-500">{t('partners.detailName')}:</span> {viewing.name}</div>
            <div><span className="font-medium text-gray-500">{t('partners.detailExperience')}:</span> {viewing.experience || '—'}</div>
            <div><span className="font-medium text-gray-500">{t('partners.detailLocation')}:</span> {viewing.location || '—'}</div>
            <div><span className="font-medium text-gray-500">{t('partners.detailDistance')}:</span> {viewing.distance != null ? `${viewing.distance} km` : '—'}</div>
            <div><span className="font-medium text-gray-500">{t('partners.detailVerified')}:</span> {viewing.verified ? t('common.yes') : t('common.no')}</div>
            <div><span className="font-medium text-gray-500">{t('partners.detailSharedTrails')}:</span> {viewing.sharedTrails ?? '—'}</div>
            <div><span className="font-medium text-gray-500">{t('partners.detailMutualFriends')}:</span> {viewing.mutualFriends ?? '—'}</div>
            <div><span className="font-medium text-gray-500">{t('partners.detailPreferredDifficulty')}:</span> {viewing.preferredDifficulty || '—'}</div>
            <div><span className="font-medium text-gray-500">{t('partners.detailInterests')}:</span> {(viewing.interests || []).join(', ') || '—'}</div>
          </div>
        )}
      </Modal>

      <Modal open={modalOpen} title={editing ? t('partners.editPartner') : t('partners.createPartner')} onClose={() => setModalOpen(false)}>
        <div className="space-y-4">
          {field('name', t('partners.fieldName'))}
          <div className="grid grid-cols-2 gap-4">
            {field('experience', t('partners.fieldExperience'), 'select-exp')}
            {field('preferredDifficulty', t('partners.fieldPreferredDifficulty'), 'select-diff')}
          </div>
          <div className="grid grid-cols-2 gap-4">
            {field('location', t('partners.fieldLocation'))}
            {field('distance', t('partners.fieldDistance'), 'number')}
          </div>
          <div className="grid grid-cols-2 gap-4">
            {field('sharedTrails', t('partners.fieldSharedTrails'), 'number')}
            {field('mutualFriends', t('partners.fieldMutualFriends'), 'number')}
          </div>
          {field('avatar', t('partners.fieldAvatar'))}
          {field('interests', t('partners.fieldInterests'))}
          {field('verified', t('partners.fieldVerified'), 'checkbox')}
          <div className="flex justify-end gap-3 pt-2">
            <button onClick={() => setModalOpen(false)} className="px-4 py-2 text-sm font-medium text-gray-700 bg-gray-100 rounded-lg hover:bg-gray-200">{t('common.cancel')}</button>
            <button onClick={handleSave} className="px-4 py-2 text-sm font-medium text-white bg-emerald-600 rounded-lg hover:bg-emerald-700">{t('common.save')}</button>
          </div>
        </div>
      </Modal>

      <ConfirmDialog
        open={!!deleting}
        title={t('partners.deletePartner')}
        message={t('partners.deleteMessage', { name: deleting?.name })}
        onConfirm={handleDelete}
        onCancel={() => setDeleting(null)}
      />
    </div>
  );
}
