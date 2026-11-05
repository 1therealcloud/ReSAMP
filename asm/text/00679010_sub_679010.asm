.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858cc4:byte
public sub_679010
public loc_67903d
.text segment byte public use32 'CODE'
sub_679010:
mov ecx, dword ptr [ecx + 8]
test ecx, ecx
je short loc_67903d
fld dword ptr [ecx + 020h]
fcomp dword ptr ds:[unk_858cc4]
fnstsw ax
test ah, 1
jne short loc_67903d
fld dword ptr [ecx + 028h]
fsubr dword ptr [ecx + 020h]
fcomp dword ptr ds:[unk_858cc4]
fnstsw ax
test ah, 5
jp short loc_67903d
mov al, 1
ret
loc_67903d:
xor al, al
ret
.text ends
end
