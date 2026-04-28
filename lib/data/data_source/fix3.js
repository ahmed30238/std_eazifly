var fs = require("fs");
var c = fs.readFileSync("remote_data_source.dart", "utf8");
c = c.replace(/message:\\s*_extractErrorMessage\\(([^)]*)\\),\\s*\\),/g, "message: _extractErrorMessage($1),");
c = c.replace(/message:\\s*"([^"]*)",\\s*\\),/g, "message: \"$1\",");
fs.writeFileSync("remote_data_source.dart", c);
console.log("DONE");
