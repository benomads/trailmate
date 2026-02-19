import { useEffect, useState } from 'react';
import api from '../api';
import DataTable from '../components/DataTable';
import Modal from '../components/Modal';
import ConfirmDialog from '../components/ConfirmDialog';
import { useLang } from '../context/LangContext';

export default function HikingHistory() {
  const { t } = useLang();
  const [records, setRecords] = useState([]);
  const [loading, setLoading] = useState(true);
  const [viewing, setViewing] = useState(null);
  const [deleting, setDeleting] = useState(null);

  const columns = [
    { key: 'id', label: t('hikingHistory.colId') },
    { key: 'userId', label: t('hikingHistory.colUserId') },
    { key: 'trailName', label: t('hikingHistory.colTrailName') },
    { key: 'date', label: t('hikingHistory.colDate') },
    { key: 'distance', label: t('hikingHistory.colDistance') },
    { key: 'duration', label: t('hikingHistory.colDuration') },
    { key: 'elevation', label: t('hikingHistory.colElevation'), render: (row) => row.elevation != null ? `${row.elevation} m` : '—' },
  ];

  useEffect(() => { loadRecords(); }, []);

  async function loadRecords() {
    try {
      const res = await api.get('/admin/hiking-history');
      setRecords(res.data);
    } catch (err) {
      console.error('Failed to load hiking history:', err);
    } finally {
      setLoading(false);
    }
  }

  async function handleDelete() {
    try {
      await api.delete(`/hiking-history/${deleting.id}`);
      setDeleting(null);
      loadRecords();
    } catch (err) {
      console.error('Failed to delete record:', err);
    }
  }

  if (loading) {
    return <div className="flex items-center justify-center h-64 text-gray-400">{t('common.loading')}</div>;
  }

  return (
    <div>
      <h2 className="text-2xl font-bold text-gray-900 mb-6">{t('hikingHistory.title')}</h2>

      <DataTable
        columns={columns}
        data={records}
        onView={(row) => setViewing(row)}
        onDelete={(row) => setDeleting(row)}
        searchPlaceholder={t('hikingHistory.search')}
      />

      <Modal open={!!viewing} title={t('hikingHistory.details')} onClose={() => setViewing(null)}>
        {viewing && (
          <div className="space-y-3 text-sm">
            <div><span className="font-medium text-gray-500">{t('hikingHistory.detailId')}:</span> {viewing.id}</div>
            <div><span className="font-medium text-gray-500">{t('hikingHistory.detailUserId')}:</span> {viewing.userId}</div>
            <div><span className="font-medium text-gray-500">{t('hikingHistory.detailTrailId')}:</span> {viewing.trailId || '—'}</div>
            <div><span className="font-medium text-gray-500">{t('hikingHistory.detailTrailName')}:</span> {viewing.trailName}</div>
            <div><span className="font-medium text-gray-500">{t('hikingHistory.detailDate')}:</span> {viewing.date}</div>
            <div><span className="font-medium text-gray-500">{t('hikingHistory.detailDistance')}:</span> {viewing.distance || '—'}</div>
            <div><span className="font-medium text-gray-500">{t('hikingHistory.detailDuration')}:</span> {viewing.duration || '—'}</div>
            <div><span className="font-medium text-gray-500">{t('hikingHistory.detailElevation')}:</span> {viewing.elevation != null ? `${viewing.elevation} m` : '—'}</div>
            <div><span className="font-medium text-gray-500">{t('hikingHistory.detailPhotos')}:</span> {viewing.photos || '—'}</div>
            <div><span className="font-medium text-gray-500">{t('hikingHistory.detailCreated')}:</span> {viewing.createdAt ? new Date(viewing.createdAt).toLocaleString() : '—'}</div>
          </div>
        )}
      </Modal>

      <ConfirmDialog
        open={!!deleting}
        title={t('hikingHistory.deleteRecord')}
        message={t('hikingHistory.deleteMessage', { id: deleting?.id })}
        onConfirm={handleDelete}
        onCancel={() => setDeleting(null)}
      />
    </div>
  );
}
