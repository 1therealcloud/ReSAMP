.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z17FindPlayerVehicleib:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN6CWorld13PlayerInFocusE:byte
extern unk_858b8c:byte
extern unk_858c58:byte
extern unk_870fcc:byte
extern unk_b7ce48:byte
extern unk_c2b9dc:byte
public CAutomobile__DebugCode
public loc_6a2fb7
public loc_6a2fc8
public loc_6a301b
public loc_6a3024
.text segment byte public use32 'CODE'
CAutomobile__DebugCode:
push esi
push edi
mov esi, ecx
movsx eax, word ptr [esi + 022h]
mov edi, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
cmp eax, esi
mov al, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
jne short loc_6a2fb7
movzx ecx, al
imul ecx, ecx, 0190h
mov edx, dword ptr [ecx + unk_b7ce48]
test edx, edx
je short loc_6a2fc8
loc_6a2fb7:
movzx edx, al
imul edx, edx, 0190h
cmp dword ptr [edx + unk_b7ce48], esi
jne short loc_6a3024
loc_6a2fc8:
movzx ecx, byte ptr [edi + 04Ah]
imul ecx, ecx, 0E0h
add ecx, offset unk_c2b9dc
mov eax, dword ptr [ecx + 4]
mov dword ptr [esi + 08Ch], eax
mov edx, dword ptr [ecx + 0Ch]
mov dword ptr [esi + 090h], edx
mov eax, dword ptr [ecx + 024h]
mov dword ptr [esi + 0A0h], eax
fld dword ptr [ecx + 010h]
fcomp dword ptr ds:[unk_858c58]
fnstsw ax
test ah, 041h
jne short loc_6a301b
fld dword ptr [ecx + 010h]
pop edi
fdiv dword ptr ds:[unk_870fcc]
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esi + 098h]
pop esi
ret
loc_6a301b:
mov ecx, dword ptr [ecx + 010h]
mov dword ptr [esi + 098h], ecx
loc_6a3024:
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
