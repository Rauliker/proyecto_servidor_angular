export const environment = {
  apiBaseUrl:
    typeof __API_BASE_URL2__ === 'undefined' ? 'http://localhost:8080/api' : __API_BASE_URL2__,
} as const;
