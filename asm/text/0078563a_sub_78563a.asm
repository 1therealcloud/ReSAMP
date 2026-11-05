.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_78563a
public loc_785659
.text segment byte public use32 'CODE'
sub_78563a:
mov eax, dword ptr [ecx]
and eax, 0F0000000h
cmp eax, 010000000h
je short loc_785659
cmp eax, 020000000h
je short loc_785659
cmp eax, 050000000h
je short loc_785659
xor eax, eax
ret
loc_785659:
xor eax, eax
inc eax
ret
.text ends
end
