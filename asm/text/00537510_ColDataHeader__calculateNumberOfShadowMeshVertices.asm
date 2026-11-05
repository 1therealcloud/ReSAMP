.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ColDataHeader__calculateNumberOfShadowMeshVertices
public loc_537521
public loc_53752a
public loc_537534
public loc_53753e
public loc_537545
public loc_537546
.text segment byte public use32 'CODE'
ColDataHeader__calculateNumberOfShadowMeshVertices:
mov edx, dword ptr [ecx + 020h]
xor eax, eax
test edx, edx
je short loc_537546
jle short loc_537545
mov ecx, dword ptr [ecx + 02Ch]
push esi
mov esi, edx
loc_537521:
movzx edx, word ptr [ecx]
cmp edx, eax
jbe short loc_53752a
mov eax, edx
loc_53752a:
movzx edx, word ptr [ecx + 2]
cmp edx, eax
jbe short loc_537534
mov eax, edx
loc_537534:
movzx edx, word ptr [ecx + 4]
cmp edx, eax
jbe short loc_53753e
mov eax, edx
loc_53753e:
add ecx, 8
dec esi
jne short loc_537521
pop esi
loc_537545:
inc eax
loc_537546:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
