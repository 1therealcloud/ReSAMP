.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_5DEFE0
public loc_5deffd
.text segment byte public use32 'CODE'
_sub_5DEFE0:
mov eax, dword ptr [ecx + 0530h]
cmp eax, 02Ah
je short loc_5deffd
cmp eax, 02Dh
je short loc_5deffd
cmp eax, 036h
je short loc_5deffd
cmp eax, 037h
je short loc_5deffd
xor al, al
ret
loc_5deffd:
mov al, 1
ret
.text ends
end
