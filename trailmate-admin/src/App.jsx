import { BrowserRouter, Routes, Route, Navigate } from 'react-router-dom';
import { AuthProvider, useAuth } from './context/AuthContext';
import { LangProvider } from './context/LangContext';
import Layout from './components/Layout';
import Login from './pages/Login';
import Dashboard from './pages/Dashboard';
import Users from './pages/Users';
import Trails from './pages/Trails';
import Products from './pages/Products';
import GroupHikes from './pages/GroupHikes';
import HikingHistory from './pages/HikingHistory';
import Messages from './pages/Messages';
import Partners from './pages/Partners';
import './App.css';

function ProtectedRoute({ children }) {
  const { admin, loading } = useAuth();
  if (loading) return <div className="flex items-center justify-center h-screen text-gray-400">Loading...</div>;
  if (!admin) return <Navigate to="/login" replace />;
  return children;
}

function AppRoutes() {
  const { admin, loading } = useAuth();

  if (loading) return <div className="flex items-center justify-center h-screen text-gray-400">Loading...</div>;

  return (
    <Routes>
      <Route path="/login" element={admin ? <Navigate to="/" replace /> : <Login />} />
      <Route element={<ProtectedRoute><Layout /></ProtectedRoute>}>
        <Route index element={<Dashboard />} />
        <Route path="users" element={<Users />} />
        <Route path="trails" element={<Trails />} />
        <Route path="products" element={<Products />} />
        <Route path="group-hikes" element={<GroupHikes />} />
        <Route path="hiking-history" element={<HikingHistory />} />
        <Route path="messages" element={<Messages />} />
        <Route path="partners" element={<Partners />} />
      </Route>
    </Routes>
  );
}

export default function App() {
  return (
    <BrowserRouter>
      <LangProvider>
        <AuthProvider>
          <AppRoutes />
        </AuthProvider>
      </LangProvider>
    </BrowserRouter>
  );
}
