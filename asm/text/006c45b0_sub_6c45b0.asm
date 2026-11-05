.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN5CHeli16HeliSearchLightsE:byte
extern _ZN5CHeli20NumberOfSearchLightsE:byte
extern unk_c1c994:byte
extern unk_c1c998:byte
extern unk_c1c99c:byte
extern unk_c1c9a0:byte
extern unk_c1c9a4:byte
extern unk_c1c9a8:byte
extern unk_c1c9ac:byte
extern unk_c1c9b0:byte
extern unk_c1c9b4:byte
extern unk_c1c9b5:byte
public sub_6c45b0
.text segment byte public use32 'CODE'
sub_6c45b0:
mov edx, dword ptr ds:[_ZN5CHeli20NumberOfSearchLightsE]
mov ecx, dword ptr [esp + 4]
fld dword ptr [ecx + 8]
mov eax, edx
fld dword ptr [ecx + 4]
mov ecx, dword ptr [ecx]
imul eax, eax, 04Ch
mov dword ptr [eax + _ZN5CHeli16HeliSearchLightsE], ecx
mov ecx, dword ptr [esp + 8]
fstp dword ptr [eax + unk_c1c994]
inc edx
fstp dword ptr [eax + unk_c1c998]
fld dword ptr [ecx + 8]
fld dword ptr [ecx + 4]
mov ecx, dword ptr [ecx]
mov dword ptr [eax + unk_c1c99c], ecx
fstp dword ptr [eax + unk_c1c9a0]
mov ecx, dword ptr [esp + 0Ch]
fstp dword ptr [eax + unk_c1c9a4]
mov dword ptr [eax + unk_c1c9a8], ecx
mov ecx, dword ptr [esp + 010h]
mov dword ptr [eax + unk_c1c9ac], ecx
mov ecx, dword ptr [esp + 014h]
mov dword ptr [eax + unk_c1c9b0], ecx
mov cl, byte ptr [esp + 018h]
mov byte ptr [eax + unk_c1c9b4], cl
mov cl, byte ptr [esp + 01Ch]
mov byte ptr [eax + unk_c1c9b5], cl
mov dword ptr ds:[_ZN5CHeli20NumberOfSearchLightsE], edx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
