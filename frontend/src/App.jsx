import { useState } from "react";
import Login from "./pages/Login";
import AdminDashboard from "./pages/AdminDashboard";
import EmployeeDashboard from "./pages/EmployeeDashboard";

export default function App() {
  const [role, setRole] = useState(localStorage.getItem("role"));

  if (!role) {
    return <Login setRole={setRole} />;
  }

  if (role?.trim() === "admin") {
    return <AdminDashboard setRole={setRole} />;
  }

  return <EmployeeDashboard setRole={setRole} />;
}