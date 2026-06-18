import { useState } from "react";
import "./App.css";

function App() {
  const [count, setCount] = useState(0);

  return (
    <main className="app-shell">
      <section className="card">
        <p className="eyebrow">Bun + Vite + React</p>
        <h1>Start building.</h1>
        <p className="intro">
          Edit <code>src/App.tsx</code>, save, and ship your next idea.
        </p>

        <button type="button" onClick={() => setCount((current) => current + 1)}>
          Count is {count}
        </button>

        <nav aria-label="Documentation">
          <a href="https://bun.sh/docs" target="_blank" rel="noreferrer">
            Bun
          </a>
          <a href="https://vite.dev/guide/" target="_blank" rel="noreferrer">
            Vite
          </a>
          <a href="https://react.dev/learn" target="_blank" rel="noreferrer">
            React
          </a>
        </nav>
      </section>
    </main>
  );
}

export default App;
