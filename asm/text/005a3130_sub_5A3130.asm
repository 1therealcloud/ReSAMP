.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6List_c7AddItemEP10ListItem_c:near
public _sub_5A3130
.text segment byte public use32 'CODE'
_sub_5A3130:
add ecx, 04C08h
jmp near ptr _ZN6List_c7AddItemEP10ListItem_c
db 090h,090h,090h,090h,090h
.text ends
end
