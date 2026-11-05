.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CShopping12ms_numPricesE:byte
extern unk_a986f0:byte
public _sub_49AD20
public loc_49ad36
public loc_49ad42
public loc_49ad45
.text segment byte public use32 'CODE'
_sub_49AD20:
mov edx, dword ptr ds:[_ZN9CShopping12ms_numPricesE]
push esi
xor eax, eax
test edx, edx
jle short loc_49ad42
mov esi, dword ptr [esp + 8]
mov ecx, offset unk_a986f0
loc_49ad36:
cmp dword ptr [ecx], esi
je short loc_49ad45
inc eax
add ecx, 018h
cmp eax, edx
jl short loc_49ad36
loc_49ad42:
or eax, 0FFFFFFFFh
loc_49ad45:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
