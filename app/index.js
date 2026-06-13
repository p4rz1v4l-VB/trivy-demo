const express = require('express');
const _ = require('lodash');
const fs = require('fs');

const app = express();

app.get('/', (req, res) => {
  const data = { message: 'Hello from trivy-demo' };
  // use lodash (older vulnerable version) for demo
  const msg = _.get(data, 'message');
  res.send(msg);
});

app.listen(3000, () => console.log('trivy-demo listening on 3000'));
