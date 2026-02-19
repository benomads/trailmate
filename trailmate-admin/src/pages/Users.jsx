import { useEffect, useState } from 'react';
import { ShieldCheck, ShieldOff, BadgeCheck, BadgeMinus } from 'lucide-react';
import api from '../api';
import DataTable from '../components/DataTable';
import Modal from '../components/Modal';
import ConfirmDialog from '../components/ConfirmDialog';
import { useLang } from '../context/LangContext';

export default function Users() {
  const { t } = useLang();
  const [users, setUsers] = useState([]);
  const [loading, setLoading] = useState(true);
  const [editing, setEditing] = useState(null);
  const [form, setForm] = useState({});
  const [viewing, setViewing] = useState(null);
  const [deleting, setDeleting] = useState(null);

  const columns = [
    { key: 'id', label: t('users.colId') },
    { key: 'name', label: t('users.colName') },
    { key: 'email', label: t('users.colEmail') },
    { key: 'experience', label: t('users.colExperience') },
    { key: 'level', label: t('users.colLevel') },
    {
      key: 'role',
      label: t('users.colRole'),
      render: (row) => {
        const color = row.role === 'admin' ? 'bg-purple-100 text-purple-700' : 'bg-gray-100 text-gray-700';
        return (
          <span className={`px-2 py-0.5 rounded-full text-xs font-medium ${color}`}>
            {row.role || 'user'}
          </span>
        );
      },
    },
    {
      key: 'verified',
      label: t('users.colVerified'),
      render: (row) => {
        const isVerified = row.verified === true;
        return (
          <span className={`px-2 py-0.5 rounded-full text-xs font-medium ${isVerified ? 'bg-blue-100 text-blue-700' : 'bg-gray-100 text-gray-500'}`}>
            {isVerified ? t('common.verified') : t('common.unverified')}
          </span>
        );
      },
    },
    {
      key: 'status',
      label: t('users.colStatus'),
      render: (row) => {
        const isBlocked = row.status === 'blocked';
        return (
          <span className={`px-2 py-0.5 rounded-full text-xs font-medium ${isBlocked ? 'bg-red-100 text-red-700' : 'bg-green-100 text-green-700'}`}>
            {isBlocked ? t('common.blocked') : t('common.active')}
          </span>
        );
      },
    },
    {
      key: 'createdAt',
      label: t('users.colCreated'),
      render: (row) => (row.createdAt ? new Date(row.createdAt).toLocaleDateString() : '—'),
    },
  ];

  useEffect(() => {
    loadUsers();
  }, []);

  async function loadUsers() {
    try {
      const res = await api.get('/admin/users');
      setUsers(res.data);
    } catch (err) {
      console.error('Failed to load users:', err);
    } finally {
      setLoading(false);
    }
  }

  function handleEdit(user) {
    setForm({
      name: user.name || '',
      experience: user.experience || '',
      location: user.location || '',
      bio: user.bio || '',
      avatar: user.avatar || '',
      role: user.role || 'user',
    });
    setEditing(user);
  }

  async function handleSave() {
    try {
      const params = new URLSearchParams();
      if (form.name) params.append('name', form.name);
      if (form.experience) params.append('experience', form.experience);
      if (form.location) params.append('location', form.location);
      if (form.bio) params.append('bio', form.bio);
      if (form.avatar) params.append('avatar', form.avatar);

      await api.put(`/users/${editing.id}?${params.toString()}`);

      if (form.role !== editing.role) {
        await api.put(`/admin/users/${editing.id}/role`, { role: form.role });
      }

      setEditing(null);
      loadUsers();
    } catch (err) {
      console.error('Failed to update user:', err);
    }
  }

  async function handleToggleStatus(user) {
    try {
      await api.put(`/admin/users/${user.id}/toggle-status`);
      loadUsers();
    } catch (err) {
      console.error('Failed to toggle user status:', err);
    }
  }

  async function handleToggleVerified(user) {
    try {
      await api.put(`/admin/users/${user.id}/toggle-verified`);
      loadUsers();
    } catch (err) {
      console.error('Failed to toggle user verified:', err);
    }
  }

  async function handleDelete() {
    try {
      await api.delete(`/admin/users/${deleting.id}`);
      setDeleting(null);
      loadUsers();
    } catch (err) {
      console.error('Failed to delete user:', err);
    }
  }

  if (loading) {
    return <div className="flex items-center justify-center h-64 text-gray-400">{t('common.loading')}</div>;
  }

  return (
    <div>
      <h2 className="text-2xl font-bold text-gray-900 mb-6">{t('users.title')}</h2>

      <DataTable
        columns={columns}
        data={users}
        onView={(user) => setViewing(user)}
        onEdit={handleEdit}
        onDelete={(user) => setDeleting(user)}
        searchPlaceholder={t('users.search')}
        extraActions={(row) => (
          <>
            <button
              onClick={() => handleToggleVerified(row)}
              className={`p-1.5 rounded-lg transition-colors ${
                row.verified
                  ? 'hover:bg-gray-100 text-blue-600'
                  : 'hover:bg-blue-50 text-gray-400'
              }`}
              title={row.verified ? t('users.removeVerification') : t('users.verifyUser')}
            >
              {row.verified ? <BadgeCheck size={16} /> : <BadgeMinus size={16} />}
            </button>
            <button
              onClick={() => handleToggleStatus(row)}
              className={`p-1.5 rounded-lg transition-colors ${
                row.status === 'blocked'
                  ? 'hover:bg-green-50 text-green-600'
                  : 'hover:bg-red-50 text-red-600'
              }`}
              title={row.status === 'blocked' ? t('users.unblockUser') : t('users.blockUser')}
            >
              {row.status === 'blocked' ? <ShieldCheck size={16} /> : <ShieldOff size={16} />}
            </button>
          </>
        )}
      />

      {/* View modal */}
      <Modal open={!!viewing} title={t('users.details')} onClose={() => setViewing(null)}>
        {viewing && (
          <div className="space-y-3 text-sm">
            <div><span className="font-medium text-gray-500">ID:</span> {viewing.id}</div>
            <div><span className="font-medium text-gray-500">{t('users.colName')}:</span> {viewing.name}</div>
            <div><span className="font-medium text-gray-500">{t('users.colEmail')}:</span> {viewing.email}</div>
            <div><span className="font-medium text-gray-500">{t('users.colRole')}:</span> {viewing.role || 'user'}</div>
            <div><span className="font-medium text-gray-500">{t('users.colStatus')}:</span> {viewing.status === 'blocked' ? t('common.blocked') : t('common.active')}</div>
            <div><span className="font-medium text-gray-500">{t('users.colVerified')}:</span> {viewing.verified ? t('common.yes') : t('common.no')}</div>
            <div><span className="font-medium text-gray-500">{t('users.colExperience')}:</span> {viewing.experience || '—'}</div>
            <div><span className="font-medium text-gray-500">{t('users.colLevel')}:</span> {viewing.level || '—'}</div>
            <div><span className="font-medium text-gray-500">Location:</span> {viewing.location || '—'}</div>
            <div><span className="font-medium text-gray-500">Bio:</span> {viewing.bio || '—'}</div>
            <div><span className="font-medium text-gray-500">Avatar:</span> {viewing.avatar || '—'}</div>
            <div><span className="font-medium text-gray-500">{t('users.colCreated')}:</span> {viewing.createdAt ? new Date(viewing.createdAt).toLocaleString() : '—'}</div>
          </div>
        )}
      </Modal>

      {/* Edit modal */}
      <Modal open={!!editing} title={t('users.editUser')} onClose={() => setEditing(null)}>
        <div className="space-y-4">
          {['name', 'experience', 'location', 'bio', 'avatar'].map((field) => (
            <div key={field}>
              <label className="block text-sm font-medium text-gray-700 mb-1 capitalize">{field}</label>
              <input
                type="text"
                value={form[field] || ''}
                onChange={(e) => setForm({ ...form, [field]: e.target.value })}
                className="w-full px-3 py-2 border border-gray-300 rounded-lg text-sm focus:outline-none focus:ring-2 focus:ring-emerald-500"
              />
            </div>
          ))}
          <div>
            <label className="block text-sm font-medium text-gray-700 mb-1">{t('users.colRole')}</label>
            <select
              value={form.role || 'user'}
              onChange={(e) => setForm({ ...form, role: e.target.value })}
              className="w-full px-3 py-2 border border-gray-300 rounded-lg text-sm focus:outline-none focus:ring-2 focus:ring-emerald-500"
            >
              <option value="user">User</option>
              <option value="admin">Admin</option>
            </select>
          </div>
          <div className="flex justify-end gap-3 pt-2">
            <button
              onClick={() => setEditing(null)}
              className="px-4 py-2 text-sm font-medium text-gray-700 bg-gray-100 rounded-lg hover:bg-gray-200"
            >
              {t('common.cancel')}
            </button>
            <button
              onClick={handleSave}
              className="px-4 py-2 text-sm font-medium text-white bg-emerald-600 rounded-lg hover:bg-emerald-700"
            >
              {t('common.save')}
            </button>
          </div>
        </div>
      </Modal>

      {/* Delete confirmation */}
      <ConfirmDialog
        open={!!deleting}
        title={t('users.deleteUser')}
        message={t('users.deleteMessage', { name: deleting?.name })}
        onConfirm={handleDelete}
        onCancel={() => setDeleting(null)}
      />
    </div>
  );
}
