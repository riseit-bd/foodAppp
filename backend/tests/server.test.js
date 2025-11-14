const request = require('supertest');
const express = require('express');

const app = express();
app.get('/', (req, res) => {
  res.send('API is running...');
});

describe('GET /', () => {
  it('responds with API is running...', (done) => {
    request(app)
      .get('/')
      .expect('API is running...', done);
  });
});
