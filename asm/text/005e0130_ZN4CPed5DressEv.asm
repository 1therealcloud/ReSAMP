.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CWorld3AddEP7CEntity:near
public _ZN4CPed5DressEv
public loc_5e0156
.text segment byte public use32 'CODE'
_ZN4CPed5DressEv:
push esi
mov esi, ecx
movsx eax, word ptr [esi + 022h]
mov edx, dword ptr [esi]
push eax
mov word ptr [esi + 022h], 0FFFFh
call dword ptr [edx + 014h]
cmp dword ptr [esi + 0530h], 032h
je short loc_5e0156
mov dword ptr [esi + 0530h], 1
loc_5e0156:
push esi
call near ptr _ZN6CWorld3AddEP7CEntity
mov eax, dword ptr [esi + 059Ch]
mov ecx, dword ptr [eax + 020h]
add esp, 4
mov dword ptr [esi + 0560h], ecx
pop esi
ret
.text ends
end
