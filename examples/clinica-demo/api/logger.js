// writes everything it receives to a file that is never rotated or deleted
const fs = require("fs");

module.exports = {
  info(message, data) {
    fs.appendFileSync("app.log", `${new Date().toISOString()} ${message} ${JSON.stringify(data)}\n`);
  },
};
