.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_b6f081:byte
extern unk_b6f1a8:byte
extern unk_b6fe34:byte
extern unk_c0b184:byte
public _ZN8CIdleCam21IdleCamGeneralProcessEv
public loc_50e6a8
public loc_50e6cf
.text segment byte public use32 'CODE'
_ZN8CIdleCam21IdleCamGeneralProcessEv:
fild dword ptr [ecx + 094h]
fcomp dword ptr [ecx + 028h]
mov cl, 0FEh
fnstsw ax
test ah, 041h
je short loc_50e6a8
and byte ptr ds:[unk_c0b184], cl
loc_50e6a8:
movzx eax, byte ptr ds:[unk_b6f081]
imul eax, eax, 0238h
cmp word ptr [eax + unk_b6f1a8], 4
je short loc_50e6cf
and byte ptr ds:[unk_c0b184], cl
mov dword ptr ds:[unk_b6fe34], 0
loc_50e6cf:
ret
.text ends
end
