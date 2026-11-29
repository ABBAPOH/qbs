import qbs.File
import qbs.TextFile

Product {
    name: "scanner-apply-order"
    type: ["side-out", "consumer-out"]

    Group {
        files: ["early.txt"]
        fileTags: ["early-in"]
    }
    Group {
        files: ["side.txt"]
        fileTags: ["side-in"]
    }
    Group {
        files: ["consumer.txt"]
        fileTags: ["consumer-in"]
    }
    Group {
        files: ["source.dep"]
        fileTags: ["source-dep"]
    }

    Scanner {
        inputs: ["early-in", "consumer-in"]
        searchPaths: [product.sourceDirectory, product.buildDirectory]
        scan: {
            var file = new TextFile(filePath, TextFile.ReadOnly);
            var lines = file.readAll().split("\n");
            file.close();
            var deps = [];
            for (var i = 0; i < lines.length; ++i) {
                var line = lines[i].trim();
                if (line.length !== 0)
                    deps.push(line);
            }
            return deps;
        }
    }

    Rule {
        inputs: ["early-in"]
        Artifact {
            filePath: "early.out"
            fileTags: ["early-out"]
        }
        prepare: {
            var cmd = new JavaScriptCommand();
            cmd.description = "generating early.out";
            cmd.sourceCode = function() { File.copy(input.filePath, output.filePath); };
            return [cmd];
        }
    }

    Rule {
        inputs: ["side-in"]
        auxiliaryInputs: ["early-out"]
        Artifact {
            filePath: "side.out"
            fileTags: ["side-out"]
        }
        prepare: {
            var cmd = new JavaScriptCommand();
            cmd.description = "generating side.out";
            cmd.sourceCode = function() { File.copy(input.filePath, output.filePath); };
            return [cmd];
        }
    }

    Rule {
        inputs: ["consumer-in"]
        auxiliaryInputs: ["early-out"]
        Artifact {
            filePath: "consumer.out"
            fileTags: ["consumer-out"]
        }
        prepare: {
            var cmd = new JavaScriptCommand();
            cmd.description = "generating consumer.out";
            cmd.sourceCode = function() { File.copy(input.filePath, output.filePath); };
            return [cmd];
        }
    }
}
