.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN12CFireManager22GetNumOfNonScriptFiresEv
public loc_538f20
public loc_538f2d
.text segment byte public use32 'CODE'
_ZN12CFireManager22GetNumOfNonScriptFiresEv:
push esi
xor eax, eax
mov edx, ecx
mov esi, 03Ch
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_538f20:
mov cl, byte ptr [edx]
test cl, 1
je short loc_538f2d
test cl, 2
jne short loc_538f2d
inc eax
loc_538f2d:
add edx, 028h
dec esi
jne short loc_538f20
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
