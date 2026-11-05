.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN7CWanted16RemovePursuitCopEP7CCopPed
public loc_562c16
public loc_562c28
.text segment byte public use32 'CODE'
_ZN7CWanted16RemovePursuitCopEP7CCopPed:
mov edx, dword ptr [esp + 4]
xor eax, eax
loc_562c16:
cmp dword ptr [ecx + eax*4 + 01F4h], edx
je short loc_562c28
inc eax
cmp eax, 0Ah
jl short loc_562c16
ret 4
loc_562c28:
mov dword ptr [ecx + eax*4 + 01F4h], 0
dec byte ptr [ecx + 018h]
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
