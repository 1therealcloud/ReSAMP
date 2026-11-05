.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CShopping13ms_bHasBoughtE:byte
extern _ZN9CShopping7ms_keysE:byte
public _ZN9CShopping15HasPlayerBoughtEj
public loc_49b5e6
public loc_49b5fa
.text segment byte public use32 'CODE'
_ZN9CShopping15HasPlayerBoughtEj:
mov ecx, dword ptr [esp + 4]
xor eax, eax
loc_49b5e6:
cmp dword ptr [eax*4 + _ZN9CShopping7ms_keysE], ecx
je short loc_49b5fa
inc eax
cmp eax, 0230h
jl short loc_49b5e6
or eax, 0FFFFFFFFh
loc_49b5fa:
mov al, byte ptr [eax + _ZN9CShopping13ms_bHasBoughtE]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
