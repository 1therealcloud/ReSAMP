.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z17FindPlayerVehicleib:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN15CClumpModelInfo14FillFrameArrayEP7RpClumpPP7RwFrame:near
extern _ZN4CPad6GetPadEi:near
extern unk_c2b9dc:byte
public _ZN5CBoat9DebugCodeEv
public loc_6f0d82
.text segment byte public use32 'CODE'
_ZN5CBoat9DebugCodeEv:
push esi
push 0
push -1
mov esi, ecx
call near ptr _Z17FindPlayerVehicleib
add esp, 8
cmp eax, esi
jne short loc_6f0d82
movzx eax, byte ptr [esi + 063Dh]
push eax
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr [eax + 018h], 0
jne short loc_6f0d82
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr [eax + 014h], 0
je short loc_6f0d82
cmp word ptr [eax + 044h], 0
jne short loc_6f0d82
movsx ecx, word ptr [esi + 022h]
mov edx, dword ptr [ecx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
movzx eax, byte ptr [edx + 04Ah]
imul eax, eax, 0E0h
add eax, offset unk_c2b9dc
push edi
lea edx, [esi + 05B0h]
mov dword ptr [esi + 0384h], eax
xor eax, eax
mov edi, edx
mov ecx, 0Ch
rep stosd
mov ecx, dword ptr [esi + 018h]
push edx
push ecx
call near ptr _ZN15CClumpModelInfo14FillFrameArrayEP7RpClumpPP7RwFrame
add esp, 8
pop edi
loc_6f0d82:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
