.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _swap
public loc_824760
public loc_82476e
.text segment byte public use32 'CODE'
_swap:
cmp eax, ecx
push esi
mov esi, edx
je short loc_82476e
test esi, esi
je short loc_82476e
push ebx
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_824760:
mov bl, byte ptr [ecx]
mov dl, byte ptr [eax]
mov byte ptr [eax], bl
inc eax
mov byte ptr [ecx], dl
inc ecx
dec esi
jne short loc_824760
pop ebx
loc_82476e:
pop esi
ret
.text ends
end
