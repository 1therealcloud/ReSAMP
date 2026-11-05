.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdaPv:near
public _ZN5CTextD2Ev
public loc_6a0159
public loc_6a016f
public loc_6a0185
public loc_6a0199
.text segment byte public use32 'CODE'
_ZN5CTextD2Ev:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 018h]
push edi
xor edi, edi
cmp eax, edi
je short loc_6a0159
push eax
call near ptr _ZdaPv
add esp, 4
mov dword ptr [esi + 018h], edi
loc_6a0159:
mov dword ptr [esi + 01Ch], edi
mov eax, dword ptr [esi + 010h]
cmp eax, edi
je short loc_6a016f
push eax
call near ptr _ZdaPv
add esp, 4
mov dword ptr [esi + 010h], edi
loc_6a016f:
mov dword ptr [esi + 014h], edi
mov eax, dword ptr [esi + 8]
cmp eax, edi
je short loc_6a0185
push eax
call near ptr _ZdaPv
add esp, 4
mov dword ptr [esi + 8], edi
loc_6a0185:
mov dword ptr [esi + 0Ch], edi
mov eax, dword ptr [esi]
cmp eax, edi
je short loc_6a0199
push eax
call near ptr _ZdaPv
add esp, 4
mov dword ptr [esi], edi
loc_6a0199:
mov dword ptr [esi + 4], edi
pop edi
pop esi
ret
db 090h
.text ends
end
