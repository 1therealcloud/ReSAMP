.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern NumExtraDirLightsInWorld:byte
extern pExtraDirectionals:byte
extern unk_c886f4:byte
extern unk_c886f8:byte
extern unk_c886fc:byte
extern unk_c88700:byte
extern unk_c88704:byte
public _Z28RemoveExtraDirectionalLightsP7RpWorld
.text segment byte public use32 'CODE'
_Z28RemoveExtraDirectionalLightsP7RpWorld:
mov ecx, dword ptr ds:[pExtraDirectionals]
xor eax, eax
mov byte ptr [ecx + 2], al
mov edx, dword ptr ds:[unk_c886f4]
mov byte ptr [edx + 2], al
mov ecx, dword ptr ds:[unk_c886f8]
mov byte ptr [ecx + 2], al
mov edx, dword ptr ds:[unk_c886fc]
mov byte ptr [edx + 2], al
mov ecx, dword ptr ds:[unk_c88700]
mov byte ptr [ecx + 2], al
mov edx, dword ptr ds:[unk_c88704]
mov byte ptr [edx + 2], al
mov dword ptr ds:[NumExtraDirLightsInWorld], eax
ret
db 090h,090h
.text ends
end
