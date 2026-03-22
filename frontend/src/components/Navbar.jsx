export default function Navbar() {
  return (
    <div style={styles.nav}>
      <h2 style={styles.logo}>Web Portal</h2>
    </div>
  );
}

const styles = {
  nav: {
    width: "100%",
    padding: "15px 30px",
    background: "#1e293b",
    color: "#fff",
    display: "flex",
    justifyContent: "space-between",
    alignItems: "center"
  },
  logo: {
    margin: 0
  }
};