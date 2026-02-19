import { useEffect, useState } from 'react';
import { Users, Mountain, ShoppingBag, Footprints, MessageSquare, Handshake } from 'lucide-react';
import api from '../api';
import StatsCard from '../components/StatsCard';
import { useLang } from '../context/LangContext';

export default function Dashboard() {
  const { t } = useLang();
  const [stats, setStats] = useState({ users: 0, trails: 0, products: 0, groupHikes: 0, messages: 0, partners: 0 });
  const [recentUsers, setRecentUsers] = useState([]);
  const [recentHistory, setRecentHistory] = useState([]);
  const [loading, setLoading] = useState(true);

  useEffect(() => {
    async function load() {
      try {
        const statsRes = await api.get('/admin/stats').catch(() => ({ data: {} }));
        setStats({
          users: statsRes.data.users || 0,
          trails: statsRes.data.trails || 0,
          products: statsRes.data.products || 0,
          groupHikes: statsRes.data.groupHikes || 0,
          messages: statsRes.data.messages || 0,
          partners: statsRes.data.partners || 0,
        });

        const [usersRes, historyRes] = await Promise.all([
          api.get('/admin/users').catch(() => ({ data: [] })),
          api.get('/admin/hiking-history').catch(() => ({ data: [] })),
        ]);

        const sortedUsers = [...usersRes.data]
          .sort((a, b) => (b.createdAt || '').localeCompare(a.createdAt || ''))
          .slice(0, 5);
        setRecentUsers(sortedUsers);

        const sortedHistory = [...historyRes.data]
          .sort((a, b) => (b.date || '').localeCompare(a.date || ''))
          .slice(0, 5);
        setRecentHistory(sortedHistory);
      } catch (err) {
        console.error('Dashboard load error:', err);
      } finally {
        setLoading(false);
      }
    }
    load();
  }, []);

  if (loading) {
    return <div className="flex items-center justify-center h-64 text-gray-400">{t('common.loading')}</div>;
  }

  return (
    <div>
      <h2 className="text-2xl font-bold text-gray-900 mb-6">{t('dashboard.title')}</h2>

      <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-4 mb-8">
        <StatsCard icon={Users} label={t('dashboard.totalUsers')} value={stats.users} color="blue" />
        <StatsCard icon={Mountain} label={t('dashboard.totalTrails')} value={stats.trails} color="emerald" />
        <StatsCard icon={ShoppingBag} label={t('dashboard.totalProducts')} value={stats.products} color="purple" />
        <StatsCard icon={Footprints} label={t('dashboard.groupHikes')} value={stats.groupHikes} color="orange" />
        <StatsCard icon={MessageSquare} label={t('dashboard.messages')} value={stats.messages} color="blue" />
        <StatsCard icon={Handshake} label={t('dashboard.partners')} value={stats.partners} color="emerald" />
      </div>

      <div className="grid grid-cols-1 lg:grid-cols-2 gap-6">
        <div className="bg-white rounded-xl shadow-sm border border-gray-200 p-5">
          <h3 className="text-lg font-semibold text-gray-900 mb-4">{t('dashboard.recentUsers')}</h3>
          {recentUsers.length === 0 ? (
            <p className="text-sm text-gray-400">{t('dashboard.noUsers')}</p>
          ) : (
            <div className="space-y-3">
              {recentUsers.map((u) => (
                <div key={u.id} className="flex items-center justify-between">
                  <div>
                    <p className="text-sm font-medium text-gray-900">{u.name}</p>
                    <p className="text-xs text-gray-500">{u.email}</p>
                  </div>
                  <span className="text-xs text-gray-400">
                    {u.createdAt ? new Date(u.createdAt).toLocaleDateString() : '—'}
                  </span>
                </div>
              ))}
            </div>
          )}
        </div>

        <div className="bg-white rounded-xl shadow-sm border border-gray-200 p-5">
          <h3 className="text-lg font-semibold text-gray-900 mb-4">{t('dashboard.recentHiking')}</h3>
          {recentHistory.length === 0 ? (
            <p className="text-sm text-gray-400">{t('dashboard.noHiking')}</p>
          ) : (
            <div className="space-y-3">
              {recentHistory.map((h) => (
                <div key={h.id} className="flex items-center justify-between">
                  <div>
                    <p className="text-sm font-medium text-gray-900">{h.trailName}</p>
                    <p className="text-xs text-gray-500">
                      User #{h.userId} &middot; {h.distance || '—'} &middot; {h.duration || '—'}
                    </p>
                  </div>
                  <span className="text-xs text-gray-400">{h.date}</span>
                </div>
              ))}
            </div>
          )}
        </div>
      </div>
    </div>
  );
}
