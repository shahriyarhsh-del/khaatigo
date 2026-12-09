export default {
  async fetch(request, env) {
    if (!env.STORE) return new Response('KhaatiGo temporarily unavailable', { status: 503, headers: { 'Cache-Control': 'no-store' } });
    return env.STORE.fetch(request);
  }
};
