{# 条ごとの行に法令 ID を付ける #}

select
    law_revision_id,
    split_part(law_revision_id, '_', 1) as law_id,
    position,
    provision,
    amend_law_num as amendment_law_number,
    url as source_url,
    headings,
    article_num as article_number,
    article_title,
    caption,
    text,
    filename as source_path
from {{ ref('raw_articles') }}
