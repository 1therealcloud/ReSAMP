.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858c98:byte
extern unk_ba67cc:byte
extern unk_c71a64:byte
extern unk_c71a68:byte
public _ZN5CFont12SetScaleLangEf
public loc_7193b4
public loc_7193ce
public loc_7193e4
.text segment byte public use32 'CODE'
_ZN5CFont12SetScaleLangEf:
movsx eax, byte ptr ds:[unk_ba67cc]
dec eax
cmp eax, 3
db 077h,021h ; ja 0x7193ce
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x7193e4]
dd offset loc_7193e4
loc_7193b4:
fld dword ptr [esp + 4]
mov eax, dword ptr [esp + 8]
fmul dword ptr ds:[unk_858c98]
mov dword ptr ds:[unk_c71a68], eax
fstp dword ptr ds:[unk_c71a64]
ret
loc_7193ce:
fld dword ptr [esp + 4]
mov eax, dword ptr [esp + 8]
fstp dword ptr ds:[unk_c71a64]
mov dword ptr ds:[unk_c71a68], eax
ret
mov edi, edi
loc_7193e4:
dd offset loc_7193b4
dd offset loc_7193b4
dd offset loc_7193b4
dd offset loc_7193b4
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
.text ends
end
