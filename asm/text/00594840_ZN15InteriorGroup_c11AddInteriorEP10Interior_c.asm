.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN15InteriorGroup_c11AddInteriorEP10Interior_c
public loc_594845
public loc_594856
.text segment byte public use32 'CODE'
_ZN15InteriorGroup_c11AddInteriorEP10Interior_c:
xor eax, eax
lea edx, [ecx + 010h]
loc_594845:
cmp dword ptr [edx], 0
je short loc_594856
inc eax
add edx, 4
cmp eax, 8
jl short loc_594845
ret 4
loc_594856:
mov edx, dword ptr [esp + 4]
mov dword ptr [ecx + eax*4 + 010h], edx
inc byte ptr [ecx + 0Fh]
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
