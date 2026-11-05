.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_685700
public loc_68571a
.text segment byte public use32 'CODE'
sub_685700:
mov eax, dword ptr [ecx + 018h]
mov ecx, eax
shr ecx, 0Dh
test cl, 1
je short loc_68571a
shr eax, 0Ch
test al, 1
je short loc_68571a
mov eax, 0E3h
ret
loc_68571a:
xor eax, eax
ret
db 090h,090h,090h
.text ends
end
