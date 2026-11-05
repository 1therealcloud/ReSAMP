.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CKeyGen8keyTableE:byte
public _ZN7CKeyGen6GetKeyEPKci
public loc_53cee0
public loc_53cefc
.text segment byte public use32 'CODE'
_ZN7CKeyGen6GetKeyEPKci:
push esi
mov esi, dword ptr [esp + 0Ch]
or eax, 0FFFFFFFFh
test esi, esi
jle short loc_53cefc
mov ecx, dword ptr [esp + 8]
loc_53cee0:
xor edx, edx
mov dl, byte ptr [ecx]
xor edx, eax
and edx, 0FFh
mov edx, dword ptr [edx*4 + _ZN7CKeyGen8keyTableE]
shr eax, 8
xor eax, edx
inc ecx
dec esi
jne short loc_53cee0
loc_53cefc:
pop esi
ret
db 090h,090h
.text ends
end
