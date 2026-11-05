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
public _ZN24CControllerConfigManager18GetIsMouseButtonUpE10RsKeyCodes
public loc_52f035
public loc_52f051
public loc_52f069
public loc_52f081
public loc_52f099
public loc_52f0b1
public loc_52f0c9
public loc_52f0e1
public loc_52f0e8
.text segment byte public use32 'CODE'
_ZN24CControllerConfigManager18GetIsMouseButtonUpE10RsKeyCodes:
mov eax, dword ptr [esp + 4]
dec eax
cmp eax, 6
db 0Fh,087h,0B3h,00h,00h,00h ; ja 0x52f0e1
db 0FFh,024h,085h,0E8h,0F0h,052h,00h ; jmp dword ptr [eax*4 + 0x52f0e8]
loc_52f035:
push 0
call near ptr _ZN4CPad6GetPadEi
mov al, byte ptr ds:[_ZN4CPad23NewMouseControllerStateE]
add esp, 4
test al, al
jne near ptr loc_52f0e1
mov al, 1
ret 4
loc_52f051:
push 0
call near ptr _ZN4CPad6GetPadEi
mov al, byte ptr ds:[unk_b7341a]
add esp, 4
test al, al
jne short loc_52f0e1
mov al, 1
ret 4
loc_52f069:
push 0
call near ptr _ZN4CPad6GetPadEi
mov al, byte ptr ds:[unk_b73419]
add esp, 4
test al, al
jne short loc_52f0e1
mov al, 1
ret 4
loc_52f081:
push 0
call near ptr _ZN4CPad6GetPadEi
mov al, byte ptr ds:[unk_b7341b]
add esp, 4
test al, al
jne short loc_52f0e1
mov al, 1
ret 4
loc_52f099:
push 0
call near ptr _ZN4CPad6GetPadEi
mov al, byte ptr ds:[unk_b7341c]
add esp, 4
test al, al
jne short loc_52f0e1
mov al, 1
ret 4
loc_52f0b1:
push 0
call near ptr _ZN4CPad6GetPadEi
mov al, byte ptr ds:[unk_b7341d]
add esp, 4
test al, al
jne short loc_52f0e1
mov al, 1
ret 4
loc_52f0c9:
push 0
call near ptr _ZN4CPad6GetPadEi
mov al, byte ptr ds:[unk_b7341e]
add esp, 4
test al, al
jne short loc_52f0e1
mov al, 1
ret 4
loc_52f0e1:
xor al, al
ret 4
db 08Bh,0FFh
loc_52f0e8:
dd offset loc_52f035
db 051h,0F0h,052h,00h,069h,0F0h,052h,00h,081h,0F0h,052h,00h,099h,0F0h,052h,00h
db 0B1h,0F0h,052h,00h,0C9h,0F0h,052h,00h,090h,090h,090h,090h,090h,090h,090h,090h
db 090h,090h,090h,090h
.text ends
end
