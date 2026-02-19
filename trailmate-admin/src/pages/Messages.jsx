import { useEffect, useState } from 'react';
import api from '../api';
import DataTable from '../components/DataTable';
import Modal from '../components/Modal';
import ConfirmDialog from '../components/ConfirmDialog';
import { useLang } from '../context/LangContext';

export default function Messages() {
  const { t } = useLang();
  const [messages, setMessages] = useState([]);
  const [loading, setLoading] = useState(true);
  const [viewing, setViewing] = useState(null);
  const [deleting, setDeleting] = useState(null);

  const columns = [
    { key: 'id', label: t('messages.colId') },
    { key: 'senderId', label: t('messages.colSenderId') },
    { key: 'receiverId', label: t('messages.colReceiverId') },
    {
      key: 'content',
      label: t('messages.colContent'),
      render: (row) => {
        const text = row.content || '';
        return text.length > 50 ? text.slice(0, 50) + '...' : text;
      },
    },
    {
      key: 'isRead',
      label: t('messages.colRead'),
      render: (row) => (
        <span className={`px-2 py-0.5 rounded-full text-xs font-medium ${
          row.isRead ? 'bg-green-100 text-green-700' : 'bg-yellow-100 text-yellow-700'
        }`}>
          {row.isRead ? t('common.yes') : t('common.no')}
        </span>
      ),
    },
    {
      key: 'createdAt',
      label: t('messages.colCreated'),
      render: (row) => row.createdAt ? new Date(row.createdAt).toLocaleDateString() : '—',
    },
  ];

  useEffect(() => { loadMessages(); }, []);

  async function loadMessages() {
    try {
      const res = await api.get('/admin/messages');
      setMessages(res.data);
    } catch (err) {
      console.error('Failed to load messages:', err);
    } finally {
      setLoading(false);
    }
  }

  async function handleDelete() {
    try {
      await api.delete(`/admin/messages/${deleting.id}`);
      setDeleting(null);
      loadMessages();
    } catch (err) {
      console.error('Failed to delete message:', err);
    }
  }

  if (loading) {
    return <div className="flex items-center justify-center h-64 text-gray-400">{t('common.loading')}</div>;
  }

  return (
    <div>
      <h2 className="text-2xl font-bold text-gray-900 mb-6">{t('messages.title')}</h2>

      <DataTable
        columns={columns}
        data={messages}
        onView={(row) => setViewing(row)}
        onDelete={(row) => setDeleting(row)}
        searchPlaceholder={t('messages.search')}
      />

      <Modal open={!!viewing} title={t('messages.details')} onClose={() => setViewing(null)}>
        {viewing && (
          <div className="space-y-3 text-sm">
            <div><span className="font-medium text-gray-500">{t('messages.detailId')}:</span> {viewing.id}</div>
            <div><span className="font-medium text-gray-500">{t('messages.detailSenderId')}:</span> {viewing.senderId}</div>
            <div><span className="font-medium text-gray-500">{t('messages.detailReceiverId')}:</span> {viewing.receiverId}</div>
            <div><span className="font-medium text-gray-500">{t('messages.detailRead')}:</span> {viewing.isRead ? t('common.yes') : t('common.no')}</div>
            <div><span className="font-medium text-gray-500">{t('messages.detailCreated')}:</span> {viewing.createdAt ? new Date(viewing.createdAt).toLocaleString() : '—'}</div>
            <div>
              <span className="font-medium text-gray-500">{t('messages.detailContent')}:</span>
              <p className="mt-1 p-3 bg-gray-50 rounded-lg text-gray-700 whitespace-pre-wrap">{viewing.content}</p>
            </div>
          </div>
        )}
      </Modal>

      <ConfirmDialog
        open={!!deleting}
        title={t('messages.deleteMessage_')}
        message={t('messages.deleteConfirm', { id: deleting?.id })}
        onConfirm={handleDelete}
        onCancel={() => setDeleting(null)}
      />
    </div>
  );
}
