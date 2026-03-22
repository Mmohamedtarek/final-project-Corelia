export default function EmployeeDashboard({ setRole }) {
  const logout = () => {
    localStorage.clear();
    setRole(null);
  };

  return (
    <div style={styles.container}>
      <h1>Employee Dashboard</h1>
      <p>Welcome Employee 👨‍💻</p>

      <button style={styles.button}>My Tasks</button>
      <button style={styles.button}>My Profile</button>

      <button onClick={logout} style={styles.logout}>
        Logout
      </button>
    </div>
  );
}

const styles = {
  container: {
    padding: "40px",
    color: "#fff",
    background: "#0f172a",
    height: "100vh"
  },
  button: {
    display: "block",
    margin: "10px 0",
    padding: "10px",
    background: "#22c55e",
    color: "#fff",
    border: "none",
    borderRadius: "6px"
  },
  logout: {
    marginTop: "20px",
    padding: "10px",
    background: "#ef4444",
    color: "#fff",
    border: "none",
    borderRadius: "6px"
  }
};