.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6List_c7AddItemEP10ListItem_c:near
public dummy_4A93B0
.text segment byte public use32 'CODE'
dummy_4A93B0:
add ecx, 01Ch
jmp near ptr _ZN6List_c7AddItemEP10ListItem_c
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
