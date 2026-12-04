import { render, screen } from "@testing-library/react";
import userEvent from "@testing-library/user-event";
import { describe, expect, it } from "vitest";
import App from "./App";

describe("App", () => {
  it("renders the starter and updates the counter", async () => {
    const user = userEvent.setup();

    render(<App />);

    expect(screen.getByRole("heading", { name: "Start building." })).toBeInTheDocument();

    const counter = screen.getByRole("button", { name: "Count is 0" });
    await user.click(counter);

    expect(counter).toHaveTextContent("Count is 1");
  });

  it("renders accessible documentation links with clean test isolation", () => {
    render(<App />);

    expect(screen.getByRole("button", { name: "Count is 0" })).toBeInTheDocument();
    expect(screen.getByRole("link", { name: "Bun" })).toHaveAttribute(
      "href",
      "https://bun.sh/docs",
    );
    expect(screen.getByRole("link", { name: "Vite" })).toHaveAttribute(
      "href",
      "https://vite.dev/guide/",
    );
    expect(screen.getByRole("link", { name: "React" })).toHaveAttribute(
      "href",
      "https://react.dev/learn",
    );
  });
});
