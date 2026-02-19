import { NavLink, useNavigate } from 'react-router-dom';
import {
  LayoutDashboard,
  Users,
  Mountain,
  ShoppingBag,
  Footprints,
  History,
  MessageSquare,
  Handshake,
  LogOut,
} from 'lucide-react';
import { useAuth } from '../context/AuthContext';
import { useLang } from '../context/LangContext';

const LANGS = [
  { code: 'en', label: 'EN' },
  { code: 'ru', label: 'RU' },
  { code: 'kk', label: 'KK' },
];

export default function Sidebar() {
  const { admin, logout } = useAuth();
  const { lang, changeLang, t } = useLang();
  const navigate = useNavigate();

  const links = [
    { to: '/', icon: LayoutDashboard, label: t('nav.dashboard') },
    { to: '/users', icon: Users, label: t('nav.users') },
    { to: '/trails', icon: Mountain, label: t('nav.trails') },
    { to: '/products', icon: ShoppingBag, label: t('nav.products') },
    { to: '/group-hikes', icon: Footprints, label: t('nav.groupHikes') },
    { to: '/partners', icon: Handshake, label: t('nav.partners') },
    { to: '/hiking-history', icon: History, label: t('nav.hikingHistory') },
    { to: '/messages', icon: MessageSquare, label: t('nav.messages') },
  ];

  function handleLogout() {
    logout();
    navigate('/login');
  }

  return (
    <aside className="w-64 bg-gray-900 text-white min-h-screen flex flex-col">
      <div className="p-6 border-b border-gray-700">
        <h1 className="text-xl font-bold tracking-tight">TrailMate Admin</h1>
      </div>
      <nav className="flex-1 p-4 space-y-1">
        {links.map(({ to, icon: Icon, label }) => (
          <NavLink
            key={to}
            to={to}
            end={to === '/'}
            className={({ isActive }) =>
              `flex items-center gap-3 px-3 py-2.5 rounded-lg text-sm font-medium transition-colors ${
                isActive
                  ? 'bg-emerald-600 text-white'
                  : 'text-gray-300 hover:bg-gray-800 hover:text-white'
              }`
            }
          >
            <Icon size={18} />
            {label}
          </NavLink>
        ))}
      </nav>
      <div className="p-4 border-t border-gray-700 space-y-3">
        {/* Language switcher */}
        <div className="flex items-center gap-1 px-1">
          {LANGS.map(({ code, label }) => (
            <button
              key={code}
              onClick={() => changeLang(code)}
              className={`flex-1 py-1 rounded-md text-xs font-semibold transition-colors ${
                lang === code
                  ? 'bg-emerald-600 text-white'
                  : 'text-gray-400 hover:bg-gray-800 hover:text-white'
              }`}
            >
              {label}
            </button>
          ))}
        </div>

        {admin && (
          <div className="px-3">
            <p className="text-sm font-medium text-white truncate">{admin.name}</p>
            <p className="text-xs text-gray-400 truncate">{admin.email}</p>
          </div>
        )}
        <button
          onClick={handleLogout}
          className="flex items-center gap-3 px-3 py-2.5 rounded-lg text-sm font-medium text-gray-300 hover:bg-gray-800 hover:text-white transition-colors w-full"
        >
          <LogOut size={18} />
          {t('nav.logout')}
        </button>
      </div>
    </aside>
  );
}
