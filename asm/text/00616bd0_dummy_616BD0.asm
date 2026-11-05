.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6List_c7AddItemEP10ListItem_c:near
public dummy_616BD0
.text segment byte public use32 'CODE'
dummy_616BD0:
mov eax, dword ptr [esp + 4]
mov dword ptr [eax + 02Ch], ecx
mov dword ptr [esp + 4], eax
add ecx, 030h
jmp near ptr _ZN6List_c7AddItemEP10ListItem_c
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
