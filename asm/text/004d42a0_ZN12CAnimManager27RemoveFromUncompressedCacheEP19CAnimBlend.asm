.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_b5eb38:byte
extern unk_b5eb40:byte
public _ZN12CAnimManager27RemoveFromUncompressedCacheEP19CAnimBlendHierarchy
public loc_4d42e4
.text segment byte public use32 'CODE'
_ZN12CAnimManager27RemoveFromUncompressedCacheEP19CAnimBlendHierarchy:
mov ecx, dword ptr [esp + 4]
mov eax, dword ptr [ecx + 014h]
test eax, eax
je short loc_4d42e4
mov edx, dword ptr [eax + 8]
push esi
mov esi, dword ptr [eax + 4]
mov dword ptr [edx + 4], esi
mov edx, dword ptr [eax + 4]
mov esi, dword ptr [eax + 8]
mov dword ptr [edx + 8], esi
mov edx, dword ptr ds:[unk_b5eb40]
mov dword ptr [eax + 8], edx
mov edx, dword ptr ds:[unk_b5eb40]
mov dword ptr [edx + 4], eax
mov dword ptr [eax + 4], offset unk_b5eb38
mov dword ptr ds:[unk_b5eb40], eax
mov dword ptr [ecx + 014h], 0
pop esi
loc_4d42e4:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
