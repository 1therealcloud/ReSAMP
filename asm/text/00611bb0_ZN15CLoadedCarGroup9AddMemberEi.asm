.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN15CLoadedCarGroup9AddMemberEi
public loc_611bb2
public loc_611bc2
.text segment byte public use32 'CODE'
_ZN15CLoadedCarGroup9AddMemberEi:
xor eax, eax
loc_611bb2:
cmp word ptr [ecx + eax*2], 0
jl short loc_611bc2
inc eax
cmp eax, 017h
jl short loc_611bb2
ret 4
loc_611bc2:
mov dx, word ptr [esp + 4]
mov word ptr [ecx + eax*2], dx
ret 4
db 090h,090h
.text ends
end
