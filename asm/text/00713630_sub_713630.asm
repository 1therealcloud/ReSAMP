.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern Camera:byte
extern unk_858edc:byte
public sub_713630
public loc_713659
.text segment byte public use32 'CODE'
sub_713630:
push ecx
mov eax, dword ptr ds:[Camera]
fld dword ptr ds:[unk_858edc]
fld dword ptr [eax + 084h]
db 0D9h,054h,024h,00h ; fst dword ptr [esp]
fcomp dword ptr ds:[unk_858edc]
fnstsw ax
test ah, 5
jp short loc_713659
fstp st(0)
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
loc_713659:
pop ecx
ret
db 090h,090h,090h,090h,090h
.text ends
end
