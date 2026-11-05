.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CPad23NewMouseControllerStateE:byte
extern _ZN4CPad23OldMouseControllerStateE:byte
extern _ZN4CPad6GetPadEi:near
extern unk_b73419:byte
extern unk_b7341a:byte
extern unk_b7341b:byte
extern unk_b7341c:byte
extern unk_b7341d:byte
extern unk_b7341e:byte
extern unk_b7342d:byte
extern unk_b7342e:byte
extern unk_b7342f:byte
extern unk_b73430:byte
extern unk_b73431:byte
extern unk_b73432:byte
public _ZN24CControllerConfigManager22GetIsMouseButtonJustUpE10RsKeyCodes
public loc_52f125
public loc_52f158
public loc_52f18b
public loc_52f1be
public loc_52f1f1
public loc_52f21c
public loc_52f247
public loc_52f272
public loc_52f278
.text segment byte public use32 'CODE'
_ZN24CControllerConfigManager22GetIsMouseButtonJustUpE10RsKeyCodes:
mov eax, dword ptr [esp + 4]
dec eax
cmp eax, 6
db 0Fh,087h,054h,01h,00h,00h ; ja 0x52f272
db 0FFh,024h,085h,078h,0F2h,052h,00h ; jmp dword ptr [eax*4 + 0x52f278]
loc_52f125:
push 0
call near ptr _ZN4CPad6GetPadEi
mov al, byte ptr ds:[_ZN4CPad23NewMouseControllerStateE]
add esp, 4
test al, al
jne near ptr loc_52f272
push 0
call near ptr _ZN4CPad6GetPadEi
mov al, byte ptr ds:[_ZN4CPad23OldMouseControllerStateE]
add esp, 4
test al, al
je near ptr loc_52f272
mov al, 1
ret 4
loc_52f158:
push 0
call near ptr _ZN4CPad6GetPadEi
mov al, byte ptr ds:[unk_b73419]
add esp, 4
test al, al
jne near ptr loc_52f272
push 0
call near ptr _ZN4CPad6GetPadEi
mov al, byte ptr ds:[unk_b7342d]
add esp, 4
test al, al
je near ptr loc_52f272
mov al, 1
ret 4
loc_52f18b:
push 0
call near ptr _ZN4CPad6GetPadEi
mov al, byte ptr ds:[unk_b7341a]
add esp, 4
test al, al
jne near ptr loc_52f272
push 0
call near ptr _ZN4CPad6GetPadEi
mov al, byte ptr ds:[unk_b7342e]
add esp, 4
test al, al
je near ptr loc_52f272
mov al, 1
ret 4
loc_52f1be:
push 0
call near ptr _ZN4CPad6GetPadEi
mov al, byte ptr ds:[unk_b7341b]
add esp, 4
test al, al
jne near ptr loc_52f272
push 0
call near ptr _ZN4CPad6GetPadEi
mov al, byte ptr ds:[unk_b7342f]
add esp, 4
test al, al
je near ptr loc_52f272
mov al, 1
ret 4
loc_52f1f1:
push 0
call near ptr _ZN4CPad6GetPadEi
mov al, byte ptr ds:[unk_b7341c]
add esp, 4
test al, al
jne short loc_52f272
push 0
call near ptr _ZN4CPad6GetPadEi
mov al, byte ptr ds:[unk_b73430]
add esp, 4
test al, al
je short loc_52f272
mov al, 1
ret 4
loc_52f21c:
push 0
call near ptr _ZN4CPad6GetPadEi
mov al, byte ptr ds:[unk_b7341d]
add esp, 4
test al, al
jne short loc_52f272
push 0
call near ptr _ZN4CPad6GetPadEi
mov al, byte ptr ds:[unk_b73431]
add esp, 4
test al, al
je short loc_52f272
mov al, 1
ret 4
loc_52f247:
push 0
call near ptr _ZN4CPad6GetPadEi
mov al, byte ptr ds:[unk_b7341e]
add esp, 4
test al, al
jne short loc_52f272
push 0
call near ptr _ZN4CPad6GetPadEi
mov al, byte ptr ds:[unk_b73432]
add esp, 4
test al, al
je short loc_52f272
mov al, 1
ret 4
loc_52f272:
xor al, al
ret 4
db 090h
loc_52f278:
dd offset loc_52f125
db 058h,0F1h,052h,00h,08Bh,0F1h,052h,00h,0BEh,0F1h,052h,00h,0F1h,0F1h,052h,00h
db 01Ch,0F2h,052h,00h,047h,0F2h,052h,00h,090h,090h,090h,090h,090h,090h,090h,090h
db 090h,090h,090h,090h
.text ends
end
