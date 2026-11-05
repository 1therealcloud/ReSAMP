.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN15CLoadedCarGroup12CountMembersEv
public loc_611c34
public loc_611c42
.text segment byte public use32 'CODE'
_ZN15CLoadedCarGroup12CountMembersEv:
xor eax, eax
xor edx, edx
loc_611c34:
cmp word ptr [ecx + edx*2], 0
jl short loc_611c42
inc eax
inc edx
cmp edx, 017h
jl short loc_611c34
loc_611c42:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
