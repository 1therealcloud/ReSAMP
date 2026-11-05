.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CKeyGen8keyTableE:byte
public _ZN7CKeyGen6GetKeyEPKc
public loc_53cf10
public loc_53cf2c
.text segment byte public use32 'CODE'
_ZN7CKeyGen6GetKeyEPKc:
mov edx, dword ptr [esp + 4]
xor ecx, ecx
mov cl, byte ptr [edx]
or eax, 0FFFFFFFFh
test cl, cl
je short loc_53cf2c
nop
loc_53cf10:
xor ecx, eax
and ecx, 0FFh
mov ecx, dword ptr [ecx*4 + _ZN7CKeyGen8keyTableE]
shr eax, 8
xor eax, ecx
mov cl, byte ptr [edx + 1]
inc edx
test cl, cl
jne short loc_53cf10
loc_53cf2c:
ret
db 090h,090h,090h
.text ends
end
