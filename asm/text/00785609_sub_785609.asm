.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_785609
public loc_785636
.text segment byte public use32 'CODE'
sub_785609:
mov eax, dword ptr [ecx]
and eax, 0FF000000h
cmp eax, 020000000h
je short loc_785636
cmp eax, 021000000h
je short loc_785636
cmp eax, 024000000h
je short loc_785636
cmp eax, 025000000h
je short loc_785636
cmp eax, 030000000h
je short loc_785636
xor eax, eax
ret
loc_785636:
xor eax, eax
inc eax
ret
.text ends
end
