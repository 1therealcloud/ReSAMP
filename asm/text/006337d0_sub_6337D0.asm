.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CEventGroup3AddER6CEventb:near
public _sub_6337D0
.text segment byte public use32 'CODE'
_sub_6337D0:
mov eax, dword ptr [ecx + 8]
mov ecx, dword ptr [esp + 4]
mov ecx, dword ptr [ecx + 047Ch]
push 0
push eax
add ecx, 068h
call near ptr _ZN11CEventGroup3AddER6CEventb
mov al, 1
ret 4
db 090h,090h,090h
.text ends
end
