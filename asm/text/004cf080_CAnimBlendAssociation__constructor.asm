.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CAnimManager15AddAnimBlockRefEi:near
extern __vt__CAnimBlendAssociation:byte
extern sub_4ceec0:near
public CAnimBlendAssociation__constructor
public loc_4cf0d8
.text segment byte public use32 'CODE'
CAnimBlendAssociation__constructor:
xor eax, eax
push esi
mov esi, ecx
mov ecx, 03F800000h
mov dword ptr [esi + 010h], eax
mov dword ptr [esi + 018h], ecx
mov dword ptr [esi + 01Ch], eax
mov dword ptr [esi + 020h], eax
mov dword ptr [esi + 024h], ecx
mov dword ptr [esi + 028h], eax
mov dword ptr [esi + 030h], eax
mov dword ptr [esi], offset __vt__CAnimBlendAssociation
mov dword ptr [esi + 4], eax
mov dword ptr [esi + 8], eax
mov eax, dword ptr [esp + 8]
push eax
mov ecx, esi
call near ptr sub_4ceec0
xor ecx, ecx
mov cx, word ptr [esi + 02Eh]
shr ecx, 0Eh
test cl, 1
jne short loc_4cf0d8
mov edx, dword ptr [esi + 014h]
mov eax, dword ptr [edx + 0Ch]
push eax
call near ptr _ZN12CAnimManager15AddAnimBlockRefEi
add esp, 4
or byte ptr [esi + 02Fh], 040h
loc_4cf0d8:
mov eax, esi
pop esi
ret 4
db 090h,090h
.text ends
end
