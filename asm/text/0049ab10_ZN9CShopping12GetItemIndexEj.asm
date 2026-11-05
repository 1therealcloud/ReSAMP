.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CShopping7ms_keysE:byte
public _ZN9CShopping12GetItemIndexEj
public loc_49ab16
public loc_49ab2a
.text segment byte public use32 'CODE'
_ZN9CShopping12GetItemIndexEj:
mov ecx, dword ptr [esp + 4]
xor eax, eax
loc_49ab16:
cmp dword ptr [eax*4 + _ZN9CShopping7ms_keysE], ecx
je short loc_49ab2a
inc eax
cmp eax, 0230h
jl short loc_49ab16
or eax, 0FFFFFFFFh
loc_49ab2a:
ret
db 090h,090h,090h,090h,090h
.text ends
end
