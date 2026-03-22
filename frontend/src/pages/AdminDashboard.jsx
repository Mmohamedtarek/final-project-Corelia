export default function AdminDashboard({ setRole }) {
  const logout = () => {
    localStorage.clear();
    setRole(null);
  };

  return (
    <div style={styles.container}>
      <div style={styles.card}>
        <h1 style={styles.title}>Admin Dashboard 👑</h1>

        <p style={styles.subtitle}>
          Welcome Admin, you have full control
        </p>

        <button style={styles.button}>
          ➕ Add Employee
        </button>

        <button style={styles.button}>
          📊 View Reports
        </button>

        <button style={styles.button}>
          📋 Manage Employees
        </button>

        <button onClick={logout} style={styles.logout}>
          Logout
        </button>
      </div>
    </div>
  );
}

const styles = {
  container: {
    height: "100vh",
    display: "flex",
    justifyContent: "center",
    alignItems: "center",
    background: "linear-gradient(135deg, #0f172a, #1e3a8a)"
  },
  card: {
    background: "#1e293b",
    padding: "40px",
    borderRadius: "16px",
    width: "350px",
    textAlign: "center",
    boxShadow: "0 0 30px rgba(0,0,0,0.6)"
  },
  title: {
    color: "#fff",
    marginBottom: "10px"
  },
  subtitle: {
    color: "#94a3b8",
    marginBottom: "20px"
  },
  button: {
    width: "100%",
    padding: "10px",
    marginBottom: "10px",
    background: "#3b82f6",
    color: "#fff",
    border: "none",
    borderRadius: "8px",
    cursor: "pointer"
  },
  logout: {
    marginTop: "15px",
    width: "100%",
    padding: "10px",
    background: "#ef4444",
    color: "#fff",
    border: "none",
    borderRadius: "8px",
    cursor: "pointer"
  }
};