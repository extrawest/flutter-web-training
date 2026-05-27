const functions = require('firebase-functions/v1');
const logger = require('firebase-functions/logger');

const ALLOWED_HOSTS = new Set([
  'randomuser.me',
  'www.randomuser.me',
  'img.dummyapi.io',
]);

function setCorsHeaders(res) {
  res.set('Access-Control-Allow-Origin', '*');
  res.set('Access-Control-Allow-Methods', 'GET, OPTIONS');
  res.set('Access-Control-Allow-Headers', 'Content-Type');
}

exports.imageProxy = functions
  .region('us-central1')
  .runWith({
    timeoutSeconds: 15,
    memory: '256MB',
  })
  .https.onRequest(async (req, res) => {
    setCorsHeaders(res);

    if (req.method === 'OPTIONS') {
      return res.status(204).send('');
    }

    if (req.method !== 'GET') {
      return res.status(405).send('Method not allowed');
    }

    try {
      const rawUrl = req.query.url;
      if (!rawUrl || typeof rawUrl !== 'string') {
        return res.status(400).send('Missing url query param');
      }

      const target = new URL(rawUrl);

      if (!ALLOWED_HOSTS.has(target.hostname)) {
        return res.status(403).send('Host is not allowed');
      }

      const upstream = await fetch(target.toString(), {
        headers: { 'User-Agent': 'web-training-dev-image-proxy/1.0' },
      });

      if (!upstream.ok) {
        return res.status(upstream.status).send('Upstream image fetch failed');
      }

      const contentType = upstream.headers.get('content-type') || 'application/octet-stream';
      const buffer = Buffer.from(await upstream.arrayBuffer());

      res.set('Content-Type', contentType);
      res.set('Cache-Control', 'public, max-age=86400');
      return res.status(200).send(buffer);
    } catch (error) {
      logger.error(error);
      return res.status(500).send('Proxy error');
    }
  });
