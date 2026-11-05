.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CPad23NewMouseControllerStateE:byte
extern _ZN4CPad6GetPadEi:near
extern unk_b73419:byte
extern unk_b7341a:byte
extern unk_b7341b:byte
extern unk_b7341c:byte
extern unk_b7341d:byte
extern unk_b7341e:byte
public _ZN24CControllerConfigManager20GetIsMouseButtonDownE10RsKeyCodes
public loc_52ef45
public loc_52ef61
public loc_52ef79
public loc_52ef91
public loc_52efa9
public loc_52efc1
public loc_52efd9
public loc_52eff1
public loc_52eff8
.text segment byte public use32 'CODE'
_ZN24CControllerConfigManager20GetIsMouseButtonDownE10RsKeyCodes:
mov eax, dword ptr [esp + 4]
dec eax
cmp eax, 6
db 0Fh,087h,0B3h,00h,00h,00h ; ja 0x52eff1
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x52eff8]
dd offset loc_52eff8
loc_52ef45:
push 0
call near ptr _ZN4CPad6GetPadEi
mov al, byte ptr ds:[_ZN4CPad23NewMouseControllerStateE]
add esp, 4
test al, al
je near ptr loc_52eff1
mov al, 1
ret 4
loc_52ef61:
push 0
call near ptr _ZN4CPad6GetPadEi
mov al, byte ptr ds:[unk_b7341a]
add esp, 4
test al, al
je short loc_52eff1
mov al, 1
ret 4
loc_52ef79:
push 0
call near ptr _ZN4CPad6GetPadEi
mov al, byte ptr ds:[unk_b73419]
add esp, 4
test al, al
je short loc_52eff1
mov al, 1
ret 4
loc_52ef91:
push 0
call near ptr _ZN4CPad6GetPadEi
mov al, byte ptr ds:[unk_b7341b]
add esp, 4
test al, al
je short loc_52eff1
mov al, 1
ret 4
loc_52efa9:
push 0
call near ptr _ZN4CPad6GetPadEi
mov al, byte ptr ds:[unk_b7341c]
add esp, 4
test al, al
je short loc_52eff1
mov al, 1
ret 4
loc_52efc1:
push 0
call near ptr _ZN4CPad6GetPadEi
mov al, byte ptr ds:[unk_b7341d]
add esp, 4
test al, al
je short loc_52eff1
mov al, 1
ret 4
loc_52efd9:
push 0
call near ptr _ZN4CPad6GetPadEi
mov al, byte ptr ds:[unk_b7341e]
add esp, 4
test al, al
je short loc_52eff1
mov al, 1
ret 4
loc_52eff1:
xor al, al
ret 4
mov edi, edi
loc_52eff8:
dd offset loc_52ef45
dd offset loc_52ef61
dd offset loc_52ef79
dd offset loc_52ef91
dd offset loc_52efa9
dd offset loc_52efc1
dd offset loc_52efd9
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
