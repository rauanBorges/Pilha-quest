// Abre duas conexões no servidor das salas e confere se a mensagem de uma chega na outra.
global.WebSocket = require('ws');
const fs = require('fs');
const mqtt = require('mqtt');
const url = fs.readFileSync('www/index.html', 'utf8').match(/wss:\/\/[^']+/)[0], t = 'pilhaquest/teste/' + Math.random().toString(36).slice(2);
const a = mqtt.connect(url), b = mqtt.connect(url), t0 = Date.now();
a.on('connect', () => a.subscribe(t, { qos: 1 }, () => { const m = () => b.publish(t, 'oi', { qos: 1 }); b.connected ? m() : b.on('connect', m); }));
a.on('message', (_, m) => { console.log('SALAS OK', url, String(m), Date.now() - t0 + ' ms'); process.exit(0); });
setTimeout(() => { console.log('SALAS SEM RESPOSTA', url); process.exit(1); }, 20000);
