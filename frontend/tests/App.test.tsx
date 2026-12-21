import { render, screen } from "@testing-library/react";
import { App } from "../src/app/App";

describe("App", () => {
  it("renders workspace heading", () => {
    render(<App />);
    expect(screen.getByText(/Office Task Management/i)).toBeInTheDocument();
  });
});
