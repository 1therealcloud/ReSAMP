.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_4652B0
public loc_4652c2
.text segment byte public use32 'CODE'
_sub_4652B0:
mov eax, ecx
xor ecx, ecx
push esi
mov byte ptr [eax + 0258h], cl
mov edx, eax
mov esi, 04Bh
loc_4652c2:
mov byte ptr [edx], cl
mov dword ptr [edx + 4], ecx
add edx, 8
dec esi
jne short loc_4652c2
pop esi
ret
db 090h
.text ends
end
