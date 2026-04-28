var fs = require("fs");
var c = fs.readFileSync("remote_data_source.dart", "utf8");
c = c.replace(/message:[\r\n\s]*statusMessage:/g, "message: ");
fs.writeFileSync("remote_data_source.dart", c);
console.log("DONE");
