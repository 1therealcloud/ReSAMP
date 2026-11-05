.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public __ZeroTail
public loc_832894
public loc_832897
public loc_83289d
.text segment byte public use32 'CODE'
__ZeroTail:
mov eax, dword ptr [esp + 8]
push 020h
pop ecx
cdq
idiv ecx
push 01Fh
pop ecx
sub ecx, edx
or edx, 0FFFFFFFFh
shl edx, cl
mov ecx, dword ptr [esp + 4]
not edx
test dword ptr [ecx + eax*4], edx
je short loc_83289d
loc_832894:
xor eax, eax
ret
loc_832897:
cmp dword ptr [ecx + eax*4], 0
jne short loc_832894
loc_83289d:
inc eax
cmp eax, 3
jl short loc_832897
xor eax, eax
inc eax
ret
.text ends
end
