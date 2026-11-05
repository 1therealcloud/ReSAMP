.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _sub_72FB00:near
public _sub_4D5F00
.text segment byte public use32 'CODE'
_sub_4D5F00:
mov eax, dword ptr [esp + 8]
push esi
mov esi, dword ptr [esp + 8]
push eax
push esi
call near ptr _sub_72FB00
add esp, 8
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
