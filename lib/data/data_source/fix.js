var fs = require("fs");
var c = fs.readFileSync("remote_data_source.dart", "utf8");
c = c.replace(/errorMessageModel: ErrorMessageModel.fromjson\(/g, "message: ErrorMessageModel.fromjson(");
c = c.replace(/ErrorMessageModel.fromjson\(([^)]+)\),/g, function(m, p1) { return "ErrorMessageModel.fromjson(" + p1 + ").statusMessage,"; });
c = c.replace(/errorMessageModel: ErrorMessageModel\(/g, "message: ");
c = c.replace(/statusMessage:/g, "statusMessage:");
fs.writeFileSync("remote_data_source.dart", c);
console.log("DONE");
