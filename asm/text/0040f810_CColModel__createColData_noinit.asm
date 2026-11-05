.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Znwj:near
public CColModel__createColData_noinit
public loc_40f865
.text segment byte public use32 'CODE'
CColModel__createColData_noinit:
push esi
mov esi, ecx
mov al, byte ptr [esi + 029h]
and al, 0FDh
push 030h
mov byte ptr [esi + 029h], al
call near ptr _Znwj
xor ecx, ecx
add esp, 4
cmp eax, ecx
je short loc_40f865
mov dl, byte ptr [eax + 7]
and dl, 0F8h
mov word ptr [eax], cx
mov word ptr [eax + 2], cx
mov word ptr [eax + 4], cx
mov byte ptr [eax + 6], cl
mov byte ptr [eax + 7], dl
mov dword ptr [eax + 8], ecx
mov dword ptr [eax + 0Ch], ecx
mov dword ptr [eax + 010h], ecx
mov dword ptr [eax + 014h], ecx
mov dword ptr [eax + 018h], ecx
mov dword ptr [eax + 01Ch], ecx
mov dword ptr [eax + 020h], ecx
mov dword ptr [eax + 024h], ecx
mov dword ptr [eax + 028h], ecx
mov dword ptr [eax + 02Ch], ecx
mov dword ptr [esi + 02Ch], eax
pop esi
ret
loc_40f865:
mov dword ptr [esi + 02Ch], ecx
pop esi
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
