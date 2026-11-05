.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN24CControllerConfigManager13GetIsKeyBlankEi15eControllerType
public loc_52f2b0
public loc_52f2bf
public loc_52f2cc
public loc_52f2d4
.text segment byte public use32 'CODE'
_ZN24CControllerConfigManager13GetIsKeyBlankEi15eControllerType:
mov eax, dword ptr [esp + 8]
cmp eax, 3
db 077h,023h ; ja 0x52f2cc
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x52f2d4]
dd offset loc_52f2d4
loc_52f2b0:
cmp dword ptr [esp + 4], 0420h
je short loc_52f2cc
xor al, al
ret 8
loc_52f2bf:
mov eax, dword ptr [esp + 4]
test eax, eax
je short loc_52f2cc
xor al, al
ret 8
loc_52f2cc:
mov al, 1
ret 8
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_52f2d4:
dd offset loc_52f2b0
dd offset loc_52f2b0
dd offset loc_52f2bf
dd offset loc_52f2bf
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
