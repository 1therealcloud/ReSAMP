.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Znwj:near
public _sub_730190
.text segment byte public use32 'CODE'
_sub_730190:
mov eax, dword ptr [esp + 4]
push esi
push edi
mov edi, dword ptr [esp + 014h]
mov esi, ecx
mov ecx, dword ptr [esp + 010h]
lea edx, [edi*4]
push edx
mov dword ptr [esi], eax
mov dword ptr [esi + 4], ecx
call near ptr _Znwj
add esp, 4
mov dword ptr [esi + 014h], eax
mov dword ptr [esi + 8], edi
xor eax, eax
pop edi
mov dword ptr [esi + 010h], eax
mov dword ptr [esi + 0Ch], eax
pop esi
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
