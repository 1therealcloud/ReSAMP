.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c88954:byte
extern unk_c88994:byte
extern unk_c889c0:byte
extern unk_c88b2c:byte
extern unk_c89114:byte
public _ZN10CExplosion18ClearAllExplosionsEv
public loc_736872
public loc_7368b0
.text segment byte public use32 'CODE'
_ZN10CExplosion18ClearAllExplosionsEv:
sub esp, 0Ch
push ebx
push ebp
push esi
push edi
mov dword ptr [esp + 010h], 0
mov ebp, dword ptr [esp + 010h]
mov dword ptr [esp + 014h], 0
mov edi, dword ptr [esp + 014h]
mov dword ptr [esp + 018h], 0
mov ebx, dword ptr [esp + 018h]
mov eax, offset unk_c88954
xor ecx, ecx
loc_736872:
mov edx, eax
mov dword ptr [edx], ebp
mov dword ptr [edx + 4], edi
mov dword ptr [edx + 8], ebx
mov dword ptr [eax - 4], ecx
mov dword ptr [eax + 0Ch], 03F800000h
mov dword ptr [eax + 030h], ecx
mov dword ptr [eax + 010h], ecx
mov dword ptr [eax + 034h], ecx
mov dword ptr [eax + 014h], ecx
mov dword ptr [eax + 018h], ecx
mov dword ptr [eax + 01Ch], ecx
mov byte ptr [eax + 024h], cl
mov dword ptr [eax + 028h], ecx
mov byte ptr [eax + 026h], 1
mov dword ptr [eax + 038h], ecx
mov esi, offset unk_c889c0
mov edx, offset unk_c88994
nop
loc_7368b0:
mov dword ptr [edx - 4], ecx
mov dword ptr [edx], ecx
mov dword ptr [edx + 4], ecx
mov dword ptr [esi - 0Ch], ecx
mov dword ptr [esi], ecx
add edx, 088h
add esi, 080h
cmp edx, offset unk_c88b2c
jl short loc_7368b0
add eax, 07Ch
cmp eax, offset unk_c89114
jl short loc_736872
pop edi
pop esi
pop ebp
pop ebx
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
