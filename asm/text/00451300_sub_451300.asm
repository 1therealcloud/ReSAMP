.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_451300
public loc_451310
public loc_451331
.text segment byte public use32 'CODE'
_sub_451300:
mov edx, dword ptr [esp + 8]
xor eax, eax
add ecx, 03548h
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_451310:
cmp dword ptr [ecx], edx
je short loc_451331
inc eax
add ecx, 4
cmp eax, 8
jl short loc_451310
mov eax, dword ptr [esp + 4]
mov word ptr [esp + 8], 0FFFFh
mov edx, dword ptr [esp + 8]
mov dword ptr [eax], edx
ret 0Ch
loc_451331:
add eax, 040h
mov word ptr [esp + 8], ax
mov ax, word ptr [esp + 0Ch]
mov word ptr [esp + 0Ah], ax
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [esp + 8]
mov dword ptr [eax], ecx
ret 0Ch
.text ends
end
