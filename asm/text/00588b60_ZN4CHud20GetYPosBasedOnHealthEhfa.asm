.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_859524:byte
extern unk_866bb4:byte
extern unk_b7cee7:byte
extern unk_c17048:byte
public _ZN4CHud20GetYPosBasedOnHealthEhfa
public loc_588baa
.text segment byte public use32 'CODE'
_ZN4CHud20GetYPosBasedOnHealthEhfa:
movzx eax, byte ptr [esp + 4]
fld dword ptr [esp + 8]
imul eax, eax, 0190h
movzx ecx, byte ptr [eax + unk_b7cee7]
mov dword ptr [esp + 4], ecx
fild dword ptr [esp + 4]
fcomp dword ptr ds:[unk_866bb4]
fnstsw ax
test ah, 5
jp short loc_588baa
movsx edx, byte ptr [esp + 0Ch]
fstp st(0)
fild dword ptr ds:[unk_c17048]
mov dword ptr [esp + 4], edx
fmul dword ptr ds:[unk_859524]
fimul dword ptr [esp + 4]
fsubr dword ptr [esp + 8]
loc_588baa:
ret
db 090h,090h,090h,090h,090h
.text ends
end
