.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern nvc:near
public sub_5d72a0
.text segment byte public use32 'CODE'
sub_5d72a0:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr [eax]
push esi
mov esi, dword ptr [esp + 8]
push ecx
push esi
call near ptr nvc
add esp, 8
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
