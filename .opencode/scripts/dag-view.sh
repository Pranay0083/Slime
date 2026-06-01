#!/usr/bin/env bash
# dag-view: generates an interactive HTML dashboard from .opencode/plans/dag.md
# Usage: bash .opencode/scripts/dag-view.sh

set -e

DAG_FILE=".opencode/plans/dag.md"
HTML_FILE=".opencode/dag-view.html"

# Colors by status
color_node() {
  local node="$1"
  local branch="slime/${node// /-}"
  # Check if branch exists (in progress or done)
  if git branch -r | grep -qi "$branch" 2>/dev/null; then
    # Check if merged to main
    if git branch -d "$branch" 2>/dev/null || git log main | grep -qi "$branch" 2>/dev/null; then
      echo "#22c55e"  # green = merged/done
    else
      echo "#eab308"  # yellow = in progress
    fi
  else
    echo "#6b7280"  # gray = pending
  fi
}

generate_html() {
  cat > "$HTML_FILE" << 'HTMLEOF'
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Slime DAG Dashboard</title>
<script src="https://cdn.jsdelivr.net/npm/mermaid@10/dist/mermaid.min.js"></script>
<style>
  * { margin: 0; padding: 0; box-sizing: border-box; }
  body { font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;
         background: #0f172a; color: #e2e8f0; padding: 24px; }
  h1 { font-size: 24px; margin-bottom: 8px; color: #f59e0b; }
  .subtitle { color: #94a3b8; margin-bottom: 24px; font-size: 14px; }
  #graph { background: #1e293b; border-radius: 12px; padding: 24px; margin-bottom: 24px; overflow-x: auto; }
  .legend { display: flex; gap: 24px; margin-bottom: 24px; flex-wrap: wrap; }
  .legend-item { display: flex; align-items: center; gap: 8px; font-size: 13px; }
  .legend-dot { width: 12px; height: 12px; border-radius: 50%; }
  .node-details { background: #1e293b; border-radius: 12px; padding: 24px; }
  .node-details h2 { font-size: 16px; margin-bottom: 16px; color: #94a3b8; }
  table { width: 100%; border-collapse: collapse; font-size: 13px; }
  th { text-align: left; padding: 8px 12px; color: #64748b; border-bottom: 1px solid #334155; }
  td { padding: 8px 12px; border-bottom: 1px solid #1e293b; }
  .status-badge { display: inline-block; padding: 2px 8px; border-radius: 9999px; font-size: 11px; font-weight: 600; }
  .status-done { background: #22c55e20; color: #22c55e; border: 1px solid #22c55e40; }
  .status-progress { background: #eab30820; color: #eab308; border: 1px solid #eab30840; }
  .status-pending { background: #6b728020; color: #6b7280; border: 1px solid #6b728040; }
  .refresh { display: inline-block; padding: 8px 16px; background: #f59e0b; color: #0f172a;
             border: none; border-radius: 8px; font-weight: 600; cursor: pointer; font-size: 13px; }
  .refresh:hover { background: #d97706; }
</style>
</head>
<body>
<h1>🗺️ Slime DAG Dashboard</h1>
<div class="subtitle" id="timestamp">Generated: loading...</div>

<div class="legend">
  <div class="legend-item"><div class="legend-dot" style="background:#22c55e"></div> Merged / Done</div>
  <div class="legend-item"><div class="legend-dot" style="background:#eab308"></div> In Progress</div>
  <div class="legend-item"><div class="legend-dot" style="background:#6b7280"></div> Pending</div>
  <button class="refresh" onclick="location.reload()">↻ Refresh</button>
</div>

<div id="graph" class="mermaid">
HTMLEOF

  # Extract and write the mermaid graph
  if [ -f "$DAG_FILE" ]; then
    # Extract mermaid content between ```mermaid and ``` markers
    sed -n '/```mermaid/,/```/p' "$DAG_FILE" | grep -v '```' >> "$HTML_FILE"
  else
    echo "flowchart TD" >> "$HTML_FILE"
    echo "  A[No DAG yet] --> B[Run slime-plan first]" >> "$HTML_FILE"
  fi

  cat >> "$HTML_FILE" << 'HTMLEOF'
</div>

<div class="node-details">
  <h2>📋 Node Status</h2>
  <table>
    <thead><tr><th>Node</th><th>Status</th><th>Branch</th></tr></thead>
    <tbody>
HTEMLEOF

  # Parse nodes from the DAG and generate table rows
  # Match node definitions like [Node Name] or NodeName
  grep -oP '\[.*?\]' "$DAG_FILE" 2>/dev/null | sort -u | while read -r node; do
    clean="${node//[\[\]]/}"
    branch="slime/${clean// /-}"
    
    if git branch -r | grep -qiF "$branch" 2>/dev/null; then
      status="in-progress"
      status_label="In Progress"
      status_class="status-progress"
    elif git log --all --oneline | grep -qiF "$branch" 2>/dev/null; then
      status="done"
      status_label="Done"
      status_class="status-done"
    else
      status="pending"
      status_label="Pending"
      status_class="status-pending"
    fi

    echo "<tr><td>$clean</td><td><span class=\"status-badge $status_class\">$status_label</span></td><td><code>$branch</code></td></tr>"
  done >> "$HTML_FILE"

  cat >> "$HTML_FILE" << 'HTMLEOF'
    </tbody>
  </table>
</div>

<script>
document.getElementById('timestamp').textContent = 'Generated: ' + new Date().toLocaleString();
</script>
</body>
</html>
HTMLEOF

  echo "✅ Dashboard generated: $HTML_FILE"
  echo "   Open it: open $HTML_FILE"
}

generate_html
