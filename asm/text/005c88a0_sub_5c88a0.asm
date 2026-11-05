.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _fwrite:near
public sub_5c88a0
public loc_5c88d8
.text segment byte public use32 'CODE'
sub_5c88a0:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
mov esi, dword ptr [edi + 018h]
mov eax, dword ptr [esi + 014h]
mov ecx, dword ptr [esi + 018h]
push eax
push 01000h
push 1
push ecx
call near ptr _fwrite
add esp, 010h
cmp eax, 01000h
je short loc_5c88d8
mov edx, dword ptr [edi]
mov dword ptr [edx + 014h], 025h
mov eax, dword ptr [edi]
push edi
call dword ptr [eax]
add esp, 4
loc_5c88d8:
mov ecx, dword ptr [esi + 018h]
pop edi
mov dword ptr [esi], ecx
mov dword ptr [esi + 4], 01000h
mov al, 1
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
