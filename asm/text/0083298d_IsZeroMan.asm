.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public __IsZeroMan
public loc_83298f
public loc_8329a3
.text segment byte public use32 'CODE'
__IsZeroMan:
xor eax, eax
loc_83298f:
mov ecx, dword ptr [esp + 4]
cmp dword ptr [ecx + eax*4], 0
jne short loc_8329a3
inc eax
cmp eax, 3
jl short loc_83298f
xor eax, eax
inc eax
ret
loc_8329a3:
xor eax, eax
ret
.text ends
end
