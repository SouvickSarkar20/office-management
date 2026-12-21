import { createTheme } from "@mui/material/styles";

export const theme = createTheme({
  palette: {
    mode: "light",
    primary: {
      main: "#1e40af",
    },
    secondary: {
      main: "#0f766e",
    },
    background: {
      default: "#f8fafc",
    },
  },
  shape: {
    borderRadius: 8,
  },
});
