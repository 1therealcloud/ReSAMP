.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN5CHeli19bPoliceHelisAllowedE:byte
extern _ZN5CHeli20NumberOfSearchLightsE:byte
extern _ZN5CHeli6pHelisE:byte
extern unk_c1c968:byte
extern unk_c1c998:byte
extern unk_c1ca30:byte
public _ZN5CHeli9InitHelisEv
public loc_6c4573
.text segment byte public use32 'CODE'
_ZN5CHeli9InitHelisEv:
xor eax, eax
mov dword ptr ds:[_ZN5CHeli6pHelisE], eax
mov dword ptr ds:[unk_c1c968], eax
mov eax, offset unk_c1c998
xor ecx, ecx
loc_6c4573:
mov dword ptr [eax - 8], ecx
mov dword ptr [eax - 4], ecx
mov dword ptr [eax], ecx
mov dword ptr [eax + 4], ecx
mov dword ptr [eax + 8], ecx
mov dword ptr [eax + 0Ch], ecx
mov dword ptr [eax + 010h], ecx
mov dword ptr [eax + 014h], ecx
add eax, 04Ch
cmp eax, offset unk_c1ca30
jl short loc_6c4573
mov dword ptr ds:[_ZN5CHeli20NumberOfSearchLightsE], ecx
mov byte ptr ds:[_ZN5CHeli19bPoliceHelisAllowedE], 1
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
