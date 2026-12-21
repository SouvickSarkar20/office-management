import { Box, Container, CssBaseline, ThemeProvider, Typography } from "@mui/material";
import { QueryClient, QueryClientProvider } from "@tanstack/react-query";
import { theme } from "../styles/theme";

const queryClient = new QueryClient();

export function App() {
  return (
    <QueryClientProvider client={queryClient}>
      <ThemeProvider theme={theme}>
        <CssBaseline />
        <Container maxWidth="md" sx={{ py: 6 }}>
          <Box>
            <Typography variant="h4" fontWeight={700} gutterBottom>
              Office Task Management (V1)
            </Typography>
            <Typography color="text.secondary">
              Monorepo skeleton initialized. Ready for Phase B &amp; C backend and Phase D UI views.
            </Typography>
          </Box>
        </Container>
      </ThemeProvider>
    </QueryClientProvider>
  );
}
