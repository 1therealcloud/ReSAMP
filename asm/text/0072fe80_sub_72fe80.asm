.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Znwj:near
public sub_72fe80
.text segment byte public use32 'CODE'
sub_72fe80:
mov eax, dword ptr [esp + 4]
mov edx, dword ptr [esp + 0Ch]
push esi
mov esi, ecx
mov ecx, dword ptr [esp + 0Ch]
push edi
mov edi, dword ptr [esp + 018h]
mov dword ptr [esi], eax
lea eax, [edi*4]
push eax
mov dword ptr [esi + 4], ecx
mov dword ptr [esi + 8], edx
call near ptr _Znwj
add esp, 4
mov dword ptr [esi + 018h], eax
mov dword ptr [esi + 0Ch], edi
xor eax, eax
pop edi
mov dword ptr [esi + 014h], eax
mov dword ptr [esi + 010h], eax
pop esi
ret 010h
db 090h
.text ends
end
