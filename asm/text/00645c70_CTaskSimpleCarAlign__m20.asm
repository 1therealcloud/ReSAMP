.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_64e740:near
extern sub_6513a0:near
public CTaskSimpleCarAlign__m20
.text segment byte public use32 'CODE'
CTaskSimpleCarAlign__m20:
sub esp, 0Ch
push esi
mov esi, ecx
mov eax, dword ptr [esi + 020h]
mov ecx, dword ptr [esi + 010h]
push eax
push ecx
lea edx, [esp + 0Ch]
push edx
call near ptr sub_64e740
mov eax, dword ptr [esi + 0Ch]
mov ecx, dword ptr [esi + 010h]
mov edx, dword ptr [esp + 020h]
add esp, 0Ch
push eax
push ecx
mov ecx, dword ptr [esi + 024h]
push edx
call near ptr sub_6513a0
mov al, 1
pop esi
add esp, 0Ch
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
