.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_5A6DE0
public loc_5a6ded
public loc_5a6df5
public loc_5a6dfd
public loc_5a6e05
public loc_5a6e0d
public loc_5a6e15
public loc_5a6e1d
public loc_5a6e25
.text segment byte public use32 'CODE'
_sub_5A6DE0:
xor eax, eax
cmp word ptr [ecx + 0Ah], ax
jl short loc_5a6ded
mov eax, 1
loc_5a6ded:
cmp word ptr [ecx + 0Ch], 0
jl short loc_5a6df5
inc eax
loc_5a6df5:
cmp word ptr [ecx + 0Eh], 0
jl short loc_5a6dfd
inc eax
loc_5a6dfd:
cmp word ptr [ecx + 010h], 0
jl short loc_5a6e05
inc eax
loc_5a6e05:
cmp word ptr [ecx + 012h], 0
jl short loc_5a6e0d
inc eax
loc_5a6e0d:
cmp word ptr [ecx + 014h], 0
jl short loc_5a6e15
inc eax
loc_5a6e15:
cmp word ptr [ecx + 016h], 0
jl short loc_5a6e1d
inc eax
loc_5a6e1d:
cmp word ptr [ecx + 018h], 0
jl short loc_5a6e25
inc eax
loc_5a6e25:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
