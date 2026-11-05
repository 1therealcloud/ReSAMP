.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CRadar12SetCoordBlipE9eBlipType7CVectorj12eBlipDisplayPc:near
extern unk_ba8704:byte
extern unk_ba8715:byte
public _ZN6CRadar22SetShortRangeCoordBlipE9eBlipType7CVectorj12eBlipDisplayPc
public loc_58395f
public loc_583984
public loc_583987
.text segment byte public use32 'CODE'
_ZN6CRadar22SetShortRangeCoordBlipE9eBlipType7CVectorj12eBlipDisplayPc:
mov eax, dword ptr [esp + 01Ch]
mov ecx, dword ptr [esp + 018h]
mov edx, dword ptr [esp + 014h]
push esi
push eax
push ecx
mov ecx, dword ptr [esp + 014h]
push edx
mov edx, dword ptr [esp + 01Ch]
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 02Ch]
mov dword ptr [eax + 4], edx
mov edx, dword ptr [esp + 020h]
push edx
mov dword ptr [eax + 8], ecx
call near ptr _ZN6CRadar12SetCoordBlipE9eBlipType7CVectorj12eBlipDisplayPc
add esp, 01Ch
cmp eax, -1
jne short loc_58395f
or eax, eax
pop esi
ret
loc_58395f:
mov ecx, eax
and ecx, 0FFFFh
lea edx, [ecx + ecx*4]
mov esi, eax
shl edx, 3
shr esi, 010h
cmp si, word ptr [edx + unk_ba8704]
jne short loc_583984
test byte ptr [edx + unk_ba8715], 2
jne short loc_583987
loc_583984:
or ecx, 0FFFFFFFFh
loc_583987:
lea ecx, [ecx + ecx*4]
mov dl, byte ptr [ecx*8 + unk_ba8715]
or dl, 4
pop esi
mov byte ptr [ecx*8 + unk_ba8715], dl
ret
db 090h,090h,090h
.text ends
end
