.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z21RwV3dTransformVectorsP5RwV3dPKS_iPK11RwMatrixTag:near
extern _ZN10Interior_c13GetTileCentreEffP5RwV3d:near
extern unk_858c98:byte
public _ZN10Interior_c15AddInteriorInfoEiffiP7CEntity
public loc_591ea7
public loc_591eb6
public loc_591ec5
public loc_591ed1
public loc_591ee9
public loc_591f7c
.text segment byte public use32 'CODE'
_ZN10Interior_c15AddInteriorInfoEiffiP7CEntity:
sub esp, 018h
push esi
mov esi, ecx
cmp byte ptr [esi + 040Dh], 010h
jge near ptr loc_591f7c
mov ecx, dword ptr [esp + 028h]
mov edx, dword ptr [esp + 024h]
lea eax, [esp + 010h]
push eax
push ecx
push edx
mov ecx, esi
call near ptr _ZN10Interior_c13GetTileCentreEffP5RwV3d
fld dword ptr [esp + 018h]
fadd dword ptr ds:[unk_858c98]
mov eax, dword ptr [esp + 02Ch]
cmp eax, -1
mov dword ptr [esp + 0Ch], 0
fstp dword ptr [esp + 018h]
mov dword ptr [esp + 8], 0
mov dword ptr [esp + 4], 0
je short loc_591ee9
cmp eax, 3
jne short loc_591ea7
mov dword ptr [esp + 4], 0BF800000h
jmp short loc_591ed1
loc_591ea7:
cmp eax, 1
jne short loc_591eb6
mov dword ptr [esp + 4], 03F800000h
jmp short loc_591ed1
loc_591eb6:
cmp eax, 2
jne short loc_591ec5
mov dword ptr [esp + 8], 03F800000h
jmp short loc_591ed1
loc_591ec5:
test eax, eax
jne short loc_591ed1
mov dword ptr [esp + 8], 0BF800000h
loc_591ed1:
lea eax, [esi + 018h]
push eax
push 1
lea ecx, [esp + 0Ch]
push ecx
lea edx, [esp + 010h]
push edx
call near ptr _Z21RwV3dTransformVectorsP5RwV3dPKS_iPK11RwMatrixTag
add esp, 010h
loc_591ee9:
movsx eax, byte ptr [esi + 040Dh]
mov cl, byte ptr [esp + 020h]
shl eax, 5
mov byte ptr [eax + esi*1 + 0590h], cl
movsx edx, byte ptr [esi + 040Dh]
mov ecx, dword ptr [esp + 010h]
shl edx, 5
lea eax, [edx + esi*1 + 0594h]
mov dword ptr [eax], ecx
mov edx, dword ptr [esp + 014h]
mov dword ptr [eax + 4], edx
mov ecx, dword ptr [esp + 018h]
mov dword ptr [eax + 8], ecx
movsx edx, byte ptr [esi + 040Dh]
mov eax, dword ptr [esp + 4]
add edx, 02Dh
shl edx, 5
add edx, esi
mov dword ptr [edx], eax
mov ecx, dword ptr [esp + 8]
mov dword ptr [edx + 4], ecx
mov eax, dword ptr [esp + 0Ch]
mov dword ptr [edx + 8], eax
movsx ecx, byte ptr [esi + 040Dh]
mov eax, dword ptr [esp + 030h]
shl ecx, 5
mov byte ptr [ecx + esi*1 + 0591h], 0
movsx edx, byte ptr [esi + 040Dh]
shl edx, 5
mov dword ptr [edx + esi*1 + 05ACh], eax
inc byte ptr [esi + 040Dh]
mov al, 1
pop esi
add esp, 018h
ret 014h
loc_591f7c:
xor al, al
pop esi
add esp, 018h
ret 014h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
