.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CBArray:byte
public _Z16FindCBFunctionIDPFvP21CAnimBlendAssociationPvE
public loc_59c9e6
public loc_59c9f7
.text segment byte public use32 'CODE'
_Z16FindCBFunctionIDPFvP21CAnimBlendAssociationPvE:
mov ecx, dword ptr [esp + 4]
xor eax, eax
loc_59c9e6:
cmp ecx, dword ptr [eax*4 + CBArray]
je short loc_59c9f7
inc eax
cmp eax, 02Dh
jl short loc_59c9e6
xor al, al
loc_59c9f7:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
