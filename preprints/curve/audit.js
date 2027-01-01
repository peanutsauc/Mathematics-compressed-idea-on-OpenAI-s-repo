"use strict";
// Usage: node audit.js /path/to/openai-math
// Only reads two source blobs. Neither TeX nor embedded HTML is executed.
const REVISION = "a2bbc6fd79ca59f967fa6599169d1e688ca75185";
const DIRECTORY = "preprints/The-arithmetic-tensor-curve-December-30-2026";

function audit(html, table, tex) {
  function check(ok, what) { if (!ok) throw Error(what); }
  const data = JSON.parse(html.split('<script id="data" type="application/json">')[1].split('</script>')[0]);
  check(data.rev === REVISION && data.dir === DIRECTORY, "Wrong source edition");
  const titles = new Map();
  for (const line of table.split(/\r?\n/)) {
    const m = line.match(/^\| \[([IVX.A-D]+)\]\(\.\.\/\1\/README\.md\) \| \[(.*?)\]\(\.\.\/\1\/paper\.pdf\) \| ([0-9,]+) \|/);
    if (!m) continue;
    const [,id,source,length] = m;
    check(!titles.has(id), "Repeated "+id);
    const title = source.replace(/<\/?i>/g,"");
    const pages = Number(length.replaceAll(",",""));
    const p = data.papers[titles.size];
    check(p && p.id === id && p.title === title && p.pages === pages, "Mismatch "+id);
    titles.set(id,pages);
  }
  check(titles.size === 39 && titles.size === data.papers.length, "Table coverage");
  const pages = [...titles.values()].reduce((a,b)=>a+b,0);
  check(pages === 19125, "Page total");
  const seen = new Set(), heads = new Set();
  let count = 0;
  const lines = tex.split(/\r?\n/);
  for (const [i,line] of lines.entries()) {
    const re = /\\jump\{\.\.\/([^/]+)\/paper\.pdf\}\{([^}]+)\}\{([^}]+)\}\{(\d+)\}/g;
    for (const [,id,dest,raw,hint] of line.matchAll(re)) {
      const page = Number(hint);
      const r = data.refs[count++];
      check(r && r.id === id && r.dest === dest && r.page === page && r.line === i+1, "Guide line "+(i+1));
      check(page >= 1 && page <= titles.get(id), "Page outside "+id);
      if (dest === "page.1") {
        check(page === 1 && !heads.has(id) && r.label === "Title", "Title "+id);
        heads.add(id);
      } else {
        const label = raw.replaceAll("~"," ").replaceAll("\\S","§").replaceAll("--","–").replace(id+", ","");
        check(label === r.label, "Wrong label on line "+(i+1));
      }
      seen.add(id+"#"+dest);
    }
  }
  check(count === tex.split("\\jump{").length-1 && count === data.refs.length, "Parser coverage");
  check(count === 265 && heads.size === 39 && seen.size === 261, "Destination totals");
  const covered = new Set();
  for (const [title, ids, prompt] of data.routes) {
    const papers = ids.split(" ");
    check(title && prompt && new Set(papers).size === papers.length, "Route "+title);
    for (const id of papers) {
      check(titles.has(id),"Unknown paper "+id);
      covered.add(id);
    }
  }
  check(data.routes.length === 7 && covered.size === titles.size, "Route coverage");
  return {papers:titles.size,pages,references:count,distinct:seen.size,routes:data.routes.length};
}

function main() {
  const fs = require("node:fs"), path = require("node:path");
  const {execFileSync} = require("node:child_process");
  const repo = process.argv[2];
  if (!repo) throw Error("Supply a Git repository containing "+REVISION);
  const read = name => execFileSync("git", ["--no-replace-objects","-C",repo,"cat-file","blob",
    REVISION+":"+DIRECTORY+"/guide/"+name], { encoding:"utf8" });
  console.log(audit(fs.readFileSync(path.join(__dirname,"atlas.html"),"utf8"),read("README.md"),read("guide.tex")));
}

main();
