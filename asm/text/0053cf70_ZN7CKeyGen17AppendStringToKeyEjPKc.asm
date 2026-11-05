.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CKeyGen8keyTableE:byte
public _ZN7CKeyGen17AppendStringToKeyEjPKc
public loc_53cf80
public loc_53cf9c
.text segment byte public use32 'CODE'
_ZN7CKeyGen17AppendStringToKeyEjPKc:
mov edx, dword ptr [esp + 8]
mov eax, dword ptr [esp + 4]
xor ecx, ecx
mov cl, byte ptr [edx]
test cl, cl
je short loc_53cf9c
loc_53cf80:
xor ecx, eax
and ecx, 0FFh
mov ecx, dword ptr [ecx*4 + _ZN7CKeyGen8keyTableE]
shr eax, 8
xor eax, ecx
mov cl, byte ptr [edx + 1]
inc edx
test cl, cl
jne short loc_53cf80
loc_53cf9c:
ret
db 090h,090h,090h
.text ends
end
