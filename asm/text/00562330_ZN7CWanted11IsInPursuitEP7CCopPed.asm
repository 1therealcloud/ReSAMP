.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN7CWanted11IsInPursuitEP7CCopPed
public loc_562340
public loc_562352
.text segment byte public use32 'CODE'
_ZN7CWanted11IsInPursuitEP7CCopPed:
mov edx, dword ptr [esp + 4]
xor eax, eax
add ecx, 01F4h
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_562340:
cmp dword ptr [ecx], edx
je short loc_562352
inc eax
add ecx, 4
cmp eax, 0Ah
jl short loc_562340
xor al, al
ret 4
loc_562352:
mov al, 1
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
