.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CPad11NewKeyStateE:byte
extern _ZN4CPad11OldKeyStateE:byte
extern _ZN4CPad6GetPadEi:near
extern unk_b72f38:byte
extern unk_b73138:byte
extern unk_b7313a:byte
extern unk_b7313c:byte
extern unk_b7313e:byte
extern unk_b73140:byte
extern unk_b73142:byte
extern unk_b73144:byte
extern unk_b73146:byte
extern unk_b73148:byte
extern unk_b7314a:byte
extern unk_b7314c:byte
extern unk_b7314e:byte
extern unk_b73150:byte
extern unk_b73152:byte
extern unk_b73154:byte
extern unk_b73156:byte
extern unk_b73158:byte
extern unk_b7315a:byte
extern unk_b7315c:byte
extern unk_b7315e:byte
extern unk_b73160:byte
extern unk_b73162:byte
extern unk_b73164:byte
extern unk_b73166:byte
extern unk_b73168:byte
extern unk_b7316a:byte
extern unk_b7316c:byte
extern unk_b7316e:byte
extern unk_b73170:byte
extern unk_b73172:byte
extern unk_b73174:byte
extern unk_b73176:byte
extern unk_b73178:byte
extern unk_b7317a:byte
extern unk_b7317c:byte
extern unk_b7317e:byte
extern unk_b73180:byte
extern unk_b73182:byte
extern unk_b73184:byte
extern unk_b73186:byte
extern unk_b73188:byte
extern unk_b7318a:byte
extern unk_b7318c:byte
extern unk_b7318e:byte
extern unk_b731a8:byte
extern unk_b733a8:byte
extern unk_b733aa:byte
extern unk_b733ac:byte
extern unk_b733ae:byte
extern unk_b733b0:byte
extern unk_b733b2:byte
extern unk_b733b4:byte
extern unk_b733b6:byte
extern unk_b733b8:byte
extern unk_b733ba:byte
extern unk_b733bc:byte
extern unk_b733be:byte
extern unk_b733c0:byte
extern unk_b733c2:byte
extern unk_b733c4:byte
extern unk_b733c6:byte
extern unk_b733c8:byte
extern unk_b733ca:byte
extern unk_b733cc:byte
extern unk_b733ce:byte
extern unk_b733d0:byte
extern unk_b733d2:byte
extern unk_b733d4:byte
extern unk_b733d6:byte
extern unk_b733d8:byte
extern unk_b733da:byte
extern unk_b733dc:byte
extern unk_b733de:byte
extern unk_b733e0:byte
extern unk_b733e2:byte
extern unk_b733e4:byte
extern unk_b733e6:byte
extern unk_b733e8:byte
extern unk_b733ea:byte
extern unk_b733ec:byte
extern unk_b733ee:byte
extern unk_b733f0:byte
extern unk_b733f2:byte
extern unk_b733f4:byte
extern unk_b733f6:byte
extern unk_b733f8:byte
extern unk_b733fa:byte
extern unk_b733fc:byte
extern unk_b733fe:byte
public _ZN24CControllerConfigManager24GetIsKeyboardKeyJustDownE10RsKeyCodes
public loc_52e48d
public loc_52e490
public loc_52e4c4
public loc_52e4e0
public loc_52e510
public loc_52e517
public loc_52e54e
public loc_52e585
public loc_52e5bc
public loc_52e5f3
public loc_52e62a
public loc_52e661
public loc_52e698
public loc_52e6cf
public loc_52e706
public loc_52e73d
public loc_52e774
public loc_52e7ab
public loc_52e7e2
public loc_52e819
public loc_52e850
public loc_52e887
public loc_52e8be
public loc_52e8f5
public loc_52e92c
public loc_52e963
public loc_52e99a
public loc_52e9d1
public loc_52ea08
public loc_52ea3f
public loc_52ea76
public loc_52eaad
public loc_52eae4
public loc_52eb1b
public loc_52eb52
public loc_52eb89
public loc_52ebc0
public loc_52ebf7
public loc_52ec2e
public loc_52ec65
public loc_52ec9c
public loc_52ecd3
public loc_52ed0a
public loc_52ed41
public loc_52ed78
public loc_52edaf
public loc_52edde
public loc_52ee0d
public loc_52ee3c
public loc_52ee44
.text segment byte public use32 'CODE'
_ZN24CControllerConfigManager24GetIsKeyboardKeyJustDownE10RsKeyCodes:
push edi
mov edi, dword ptr [esp + 8]
cmp edi, 0FFh
jge short loc_52e48d
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr [edi*2 + unk_b731a8], 0
je short loc_52e48d
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr [edi*2 + unk_b72f38], 0
jne short loc_52e48d
mov al, 1
pop edi
ret 4
loc_52e48d:
push esi
xor esi, esi
loc_52e490:
lea eax, [esi + 03E9h]
cmp eax, edi
jne short loc_52e4c4
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr [esi*2 + _ZN4CPad11NewKeyStateE], 0
je short loc_52e4c4
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr [esi*2 + _ZN4CPad11OldKeyStateE], 0
db 074h,04Ch ; je 0x52e510
loc_52e4c4:
inc esi
cmp esi, 0Ch
jl short loc_52e490
lea eax, [edi - 03E8h]
cmp eax, 037h
db 0Fh,087h,063h,09h,00h,00h ; ja 0x52ee3c
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x52ee44]
dd offset loc_52ee44
loc_52e4e0:
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b733a8], 0
je near ptr loc_52ee3c
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b73138], 0
jne near ptr loc_52ee3c
loc_52e510:
pop esi
mov al, 1
pop edi
ret 4
loc_52e517:
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b733aa], 0
je near ptr loc_52ee3c
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b7313a], 0
jne near ptr loc_52ee3c
pop esi
mov al, 1
pop edi
ret 4
loc_52e54e:
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b733ac], 0
je near ptr loc_52ee3c
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b7313c], 0
jne near ptr loc_52ee3c
pop esi
mov al, 1
pop edi
ret 4
loc_52e585:
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b733ae], 0
je near ptr loc_52ee3c
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b7313e], 0
jne near ptr loc_52ee3c
pop esi
mov al, 1
pop edi
ret 4
loc_52e5bc:
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b733b0], 0
je near ptr loc_52ee3c
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b73140], 0
jne near ptr loc_52ee3c
pop esi
mov al, 1
pop edi
ret 4
loc_52e5f3:
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b733b2], 0
je near ptr loc_52ee3c
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b73142], 0
jne near ptr loc_52ee3c
pop esi
mov al, 1
pop edi
ret 4
loc_52e62a:
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b733b4], 0
je near ptr loc_52ee3c
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b73144], 0
jne near ptr loc_52ee3c
pop esi
mov al, 1
pop edi
ret 4
loc_52e661:
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b733b6], 0
je near ptr loc_52ee3c
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b73146], 0
jne near ptr loc_52ee3c
pop esi
mov al, 1
pop edi
ret 4
loc_52e698:
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b733b8], 0
je near ptr loc_52ee3c
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b73148], 0
jne near ptr loc_52ee3c
pop esi
mov al, 1
pop edi
ret 4
loc_52e6cf:
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b733ba], 0
je near ptr loc_52ee3c
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b7314a], 0
jne near ptr loc_52ee3c
pop esi
mov al, 1
pop edi
ret 4
loc_52e706:
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b733bc], 0
je near ptr loc_52ee3c
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b7314c], 0
jne near ptr loc_52ee3c
pop esi
mov al, 1
pop edi
ret 4
loc_52e73d:
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b733be], 0
je near ptr loc_52ee3c
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b7314e], 0
jne near ptr loc_52ee3c
pop esi
mov al, 1
pop edi
ret 4
loc_52e774:
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b733c0], 0
je near ptr loc_52ee3c
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b73150], 0
jne near ptr loc_52ee3c
pop esi
mov al, 1
pop edi
ret 4
loc_52e7ab:
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b733c2], 0
je near ptr loc_52ee3c
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b73152], 0
jne near ptr loc_52ee3c
pop esi
mov al, 1
pop edi
ret 4
loc_52e7e2:
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b733c4], 0
je near ptr loc_52ee3c
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b73154], 0
jne near ptr loc_52ee3c
pop esi
mov al, 1
pop edi
ret 4
loc_52e819:
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b733c6], 0
je near ptr loc_52ee3c
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b73156], 0
jne near ptr loc_52ee3c
pop esi
mov al, 1
pop edi
ret 4
loc_52e850:
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b733c8], 0
je near ptr loc_52ee3c
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b73158], 0
jne near ptr loc_52ee3c
pop esi
mov al, 1
pop edi
ret 4
loc_52e887:
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b733ca], 0
je near ptr loc_52ee3c
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b7315a], 0
jne near ptr loc_52ee3c
pop esi
mov al, 1
pop edi
ret 4
loc_52e8be:
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b733cc], 0
je near ptr loc_52ee3c
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b7315c], 0
jne near ptr loc_52ee3c
pop esi
mov al, 1
pop edi
ret 4
loc_52e8f5:
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b733ce], 0
je near ptr loc_52ee3c
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b7315e], 0
jne near ptr loc_52ee3c
pop esi
mov al, 1
pop edi
ret 4
loc_52e92c:
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b733d0], 0
je near ptr loc_52ee3c
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b73160], 0
jne near ptr loc_52ee3c
pop esi
mov al, 1
pop edi
ret 4
loc_52e963:
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b733d2], 0
je near ptr loc_52ee3c
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b73162], 0
jne near ptr loc_52ee3c
pop esi
mov al, 1
pop edi
ret 4
loc_52e99a:
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b733d4], 0
je near ptr loc_52ee3c
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b73164], 0
jne near ptr loc_52ee3c
pop esi
mov al, 1
pop edi
ret 4
loc_52e9d1:
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b733d6], 0
je near ptr loc_52ee3c
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b73166], 0
jne near ptr loc_52ee3c
pop esi
mov al, 1
pop edi
ret 4
loc_52ea08:
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b733d8], 0
je near ptr loc_52ee3c
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b73168], 0
jne near ptr loc_52ee3c
pop esi
mov al, 1
pop edi
ret 4
loc_52ea3f:
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b733da], 0
je near ptr loc_52ee3c
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b7316a], 0
jne near ptr loc_52ee3c
pop esi
mov al, 1
pop edi
ret 4
loc_52ea76:
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b733dc], 0
je near ptr loc_52ee3c
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b7316c], 0
jne near ptr loc_52ee3c
pop esi
mov al, 1
pop edi
ret 4
loc_52eaad:
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b733de], 0
je near ptr loc_52ee3c
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b7316e], 0
jne near ptr loc_52ee3c
pop esi
mov al, 1
pop edi
ret 4
loc_52eae4:
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b733e0], 0
je near ptr loc_52ee3c
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b73170], 0
jne near ptr loc_52ee3c
pop esi
mov al, 1
pop edi
ret 4
loc_52eb1b:
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b733e2], 0
je near ptr loc_52ee3c
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b73172], 0
jne near ptr loc_52ee3c
pop esi
mov al, 1
pop edi
ret 4
loc_52eb52:
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b733e4], 0
je near ptr loc_52ee3c
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b73174], 0
jne near ptr loc_52ee3c
pop esi
mov al, 1
pop edi
ret 4
loc_52eb89:
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b733e6], 0
je near ptr loc_52ee3c
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b73176], 0
jne near ptr loc_52ee3c
pop esi
mov al, 1
pop edi
ret 4
loc_52ebc0:
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b733e8], 0
je near ptr loc_52ee3c
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b73178], 0
jne near ptr loc_52ee3c
pop esi
mov al, 1
pop edi
ret 4
loc_52ebf7:
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b733ea], 0
je near ptr loc_52ee3c
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b7317a], 0
jne near ptr loc_52ee3c
pop esi
mov al, 1
pop edi
ret 4
loc_52ec2e:
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b733ec], 0
je near ptr loc_52ee3c
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b7317c], 0
jne near ptr loc_52ee3c
pop esi
mov al, 1
pop edi
ret 4
loc_52ec65:
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b733f0], 0
je near ptr loc_52ee3c
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b73180], 0
jne near ptr loc_52ee3c
pop esi
mov al, 1
pop edi
ret 4
loc_52ec9c:
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b733ee], 0
je near ptr loc_52ee3c
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b7317e], 0
jne near ptr loc_52ee3c
pop esi
mov al, 1
pop edi
ret 4
loc_52ecd3:
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b733f2], 0
je near ptr loc_52ee3c
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b73182], 0
jne near ptr loc_52ee3c
pop esi
mov al, 1
pop edi
ret 4
loc_52ed0a:
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b733f4], 0
je near ptr loc_52ee3c
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b73184], 0
jne near ptr loc_52ee3c
pop esi
mov al, 1
pop edi
ret 4
loc_52ed41:
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b733f6], 0
je near ptr loc_52ee3c
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b73186], 0
jne near ptr loc_52ee3c
pop esi
mov al, 1
pop edi
ret 4
loc_52ed78:
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b733f8], 0
je near ptr loc_52ee3c
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b73188], 0
jne near ptr loc_52ee3c
pop esi
mov al, 1
pop edi
ret 4
loc_52edaf:
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b733fa], 0
je short loc_52ee3c
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b7318a], 0
jne short loc_52ee3c
pop esi
mov al, 1
pop edi
ret 4
loc_52edde:
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b733fc], 0
je short loc_52ee3c
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b7318c], 0
jne short loc_52ee3c
pop esi
mov al, 1
pop edi
ret 4
loc_52ee0d:
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b733fe], 0
je short loc_52ee3c
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b7318e], 0
jne short loc_52ee3c
pop esi
mov al, 1
pop edi
ret 4
loc_52ee3c:
pop esi
xor al, al
pop edi
ret 4
nop
loc_52ee44:
dd offset loc_52e4e0
dd offset loc_52ee3c
dd offset loc_52ee3c
dd offset loc_52ee3c
dd offset loc_52ee3c
dd offset loc_52ee3c
dd offset loc_52ee3c
dd offset loc_52ee3c
dd offset loc_52ee3c
dd offset loc_52ee3c
dd offset loc_52ee3c
dd offset loc_52ee3c
dd offset loc_52ee3c
dd offset loc_52e517
dd offset loc_52e54e
dd offset loc_52e585
dd offset loc_52e5bc
dd offset loc_52e5f3
dd offset loc_52e62a
dd offset loc_52e661
dd offset loc_52e698
dd offset loc_52e6cf
dd offset loc_52e706
dd offset loc_52e7e2
dd offset loc_52e819
dd offset loc_52e887
dd offset loc_52e850
dd offset loc_52e8f5
dd offset loc_52e92c
dd offset loc_52e963
dd offset loc_52e99a
dd offset loc_52e9d1
dd offset loc_52ea08
dd offset loc_52e7ab
dd offset loc_52ea3f
dd offset loc_52ea76
dd offset loc_52eaad
dd offset loc_52eae4
dd offset loc_52eb1b
dd offset loc_52e8be
dd offset loc_52e73d
dd offset loc_52e774
dd offset loc_52eb52
dd offset loc_52eb89
dd offset loc_52ebc0
dd offset loc_52ebf7
dd offset loc_52ec2e
dd offset loc_52ec9c
dd offset loc_52ec65
dd offset loc_52ecd3
dd offset loc_52ed0a
dd offset loc_52ed41
dd offset loc_52ed78
dd offset loc_52edaf
dd offset loc_52edde
dd offset loc_52ee0d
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
