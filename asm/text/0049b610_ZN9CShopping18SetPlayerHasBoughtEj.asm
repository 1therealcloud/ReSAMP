.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CShopping13ms_bHasBoughtE:byte
extern _ZN9CShopping7ms_keysE:byte
public _ZN9CShopping18SetPlayerHasBoughtEj
public loc_49b616
public loc_49b62a
.text segment byte public use32 'CODE'
_ZN9CShopping18SetPlayerHasBoughtEj:
mov ecx, dword ptr [esp + 4]
xor eax, eax
loc_49b616:
cmp dword ptr [eax*4 + _ZN9CShopping7ms_keysE], ecx
je short loc_49b62a
inc eax
cmp eax, 0230h
jl short loc_49b616
or eax, 0FFFFFFFFh
loc_49b62a:
mov byte ptr [eax + _ZN9CShopping13ms_bHasBoughtE], 1
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
