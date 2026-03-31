#!/bin/bash
# 获取小红书帖子详情

NOTE_ID="$1"
XSEC_TOKEN="$2"

if [ -z "$NOTE_ID" ] || [ -z "$XSEC_TOKEN" ]; then
    echo "用法: $0 <feed_id> <xsec_token> [--no-comments]"
    echo ""
    echo "feed_id 和 xsec_token 可从搜索或推荐结果中获取"
    echo ""
    echo "选项:"
    echo "  --no-comments    不加载评论（默认加载全部评论）"
    exit 1
fi

# 默认加载评论
LOAD_COMMENTS=true
for arg in "$@"; do
    case "$arg" in
        --no-comments) LOAD_COMMENTS=false ;;
    esac
done

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
ARGS=$(jq -n --arg fid "$NOTE_ID" --arg tok "$XSEC_TOKEN" \
  --argjson comments "$LOAD_COMMENTS" \
  '{"feed_id":$fid,"xsec_token":$tok,"load_all_comments":$comments}')
"$SCRIPT_DIR/mcp-call.sh" get_feed_detail "$ARGS"
