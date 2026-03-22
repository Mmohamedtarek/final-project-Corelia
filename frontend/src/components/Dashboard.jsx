export default function Dashboard({ getData, data, error }) {
  return (
    <div style={styles.container}>
      <h2 style={styles.title}>Dashboard</h2>

      <button onClick={getData} style={styles.button}>
        Get Secure Data
      </button>

      {data && <p style={styles.success}>{data}</p>}
      {error && <p style={styles.error}>{error}</p>}
    </div>
  );
}

const styles = {
  container: {
    padding: "30px",
    color: "#fff"
  },
  title: {
    marginBottom: "20px"
  },
  button: {
    padding: "10px 20px",
    background: "#3b82f6",
    border: "none",
    borderRadius: "6px",
    color: "#fff",
    cursor: "pointer"
  },
  success: {
    color: "#4ade80",
    marginTop: "15px"
  },
  error: {
    color: "#f87171",
    marginTop: "15px"
  }
};