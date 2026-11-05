.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern unk_c2b9dc:byte
public CGarage__IsVehicleAcceptByThisTunningGarage
public loc_44775d
public loc_447762
public loc_447773
public loc_44777f
.text segment byte public use32 'CODE'
CGarage__IsVehicleAcceptByThisTunningGarage:
mov eax, dword ptr [esp + 4]
test eax, eax
je short loc_44777f
movsx eax, word ptr [eax + 022h]
mov edx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
movzx eax, byte ptr [edx + 04Ah]
movzx ecx, byte ptr [ecx + 04Ch]
imul eax, eax, 0E0h
add eax, offset unk_c2b9dc
sub ecx, 024h
je short loc_447773
dec ecx
je short loc_447762
dec ecx
jne short loc_44777f
test dword ptr [eax + 0D0h], 06000000h
jne short loc_44777f
loc_44775d:
mov al, 1
ret 4
loc_447762:
test dword ptr [eax + 0D0h], 04000000h
je short loc_44777f
mov al, 1
ret 4
loc_447773:
test dword ptr [eax + 0D0h], 02000000h
jne short loc_44775d
loc_44777f:
xor al, al
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
