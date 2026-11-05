.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6List_c7AddItemEP10ListItem_c:near
public _ZN17InteriorManager_c20ReturnInteriorToPoolEP10Interior_c
.text segment byte public use32 'CODE'
_ZN17InteriorManager_c20ReturnInteriorToPoolEP10Interior_c:
add ecx, 03CA0h
jmp near ptr _ZN6List_c7AddItemEP10ListItem_c
db 090h,090h,090h,090h,090h
.text ends
end
