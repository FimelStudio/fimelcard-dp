
# 新部分

# 26.2 的组件 extra 必须非空；空手牌保留空 text，不输出 extra:[]。
execute if data storage fimel_title:io text.extra unless data storage fimel_title:io text.extra[0] run data remove storage fimel_title:io text.extra

data modify storage fimel_title:io text_buffer append value {text:"", font:"", extra:[]}
data modify storage fimel_title:io text_buffer[-1].extra append from storage fimel_title:io text
data modify storage fimel_title:io text_buffer[-1].font set from storage fimel_title:io font

data modify storage fimel_title:io neg_text_buffer append value {text:"", font:"",extra:[]}
data modify storage fimel_title:io neg_text_buffer[-1].extra append from storage fimel_title:io text
data modify storage fimel_title:io neg_text_buffer[-1].font set from storage fimel_title:io neg_font

