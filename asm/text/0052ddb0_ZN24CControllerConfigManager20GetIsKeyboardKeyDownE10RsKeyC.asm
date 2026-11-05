.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CPad11NewKeyStateE:byte
extern _ZN4CPad6GetPadEi:near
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
public _ZN24CControllerConfigManager20GetIsKeyboardKeyDownE10RsKeyCodes
public loc_52ddd8
public loc_52dde0
public loc_52ddff
public loc_52de1b
public loc_52de33
public loc_52de3a
public loc_52de59
public loc_52de78
public loc_52de97
public loc_52deb6
public loc_52ded5
public loc_52def4
public loc_52df13
public loc_52df32
public loc_52df51
public loc_52df70
public loc_52df8f
public loc_52dfae
public loc_52dfcd
public loc_52dfec
public loc_52e00b
public loc_52e02a
public loc_52e049
public loc_52e068
public loc_52e087
public loc_52e0a6
public loc_52e0c5
public loc_52e0e4
public loc_52e103
public loc_52e122
public loc_52e141
public loc_52e160
public loc_52e17f
public loc_52e19e
public loc_52e1bd
public loc_52e1dc
public loc_52e1fb
public loc_52e21a
public loc_52e239
public loc_52e258
public loc_52e277
public loc_52e296
public loc_52e2b5
public loc_52e2d4
public loc_52e2ef
public loc_52e30a
public loc_52e325
public loc_52e340
public loc_52e35b
public loc_52e364
.text segment byte public use32 'CODE'
_ZN24CControllerConfigManager20GetIsKeyboardKeyDownE10RsKeyCodes:
push edi
mov edi, dword ptr [esp + 8]
cmp edi, 0FFh
jge short loc_52ddd8
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr [edi*2 + unk_b731a8], 0
je short loc_52ddd8
mov al, 1
pop edi
ret 4
loc_52ddd8:
push esi
xor esi, esi
jmp short loc_52dde0
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_52dde0:
lea eax, [esi + 03E9h]
cmp eax, edi
jne short loc_52ddff
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr [esi*2 + _ZN4CPad11NewKeyStateE], 0
db 075h,034h ; jne 0x52de33
loc_52ddff:
inc esi
cmp esi, 0Ch
jl short loc_52dde0
lea eax, [edi - 03E8h]
cmp eax, 037h
db 0Fh,087h,047h,05h,00h,00h ; ja 0x52e35b
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x52e364]
dd offset loc_52e364
loc_52de1b:
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b733a8], 0
je near ptr loc_52e35b
loc_52de33:
pop esi
mov al, 1
pop edi
ret 4
loc_52de3a:
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b733aa], 0
je near ptr loc_52e35b
pop esi
mov al, 1
pop edi
ret 4
loc_52de59:
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b733ac], 0
je near ptr loc_52e35b
pop esi
mov al, 1
pop edi
ret 4
loc_52de78:
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b733ae], 0
je near ptr loc_52e35b
pop esi
mov al, 1
pop edi
ret 4
loc_52de97:
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b733b0], 0
je near ptr loc_52e35b
pop esi
mov al, 1
pop edi
ret 4
loc_52deb6:
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b733b2], 0
je near ptr loc_52e35b
pop esi
mov al, 1
pop edi
ret 4
loc_52ded5:
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b733b4], 0
je near ptr loc_52e35b
pop esi
mov al, 1
pop edi
ret 4
loc_52def4:
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b733b6], 0
je near ptr loc_52e35b
pop esi
mov al, 1
pop edi
ret 4
loc_52df13:
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b733b8], 0
je near ptr loc_52e35b
pop esi
mov al, 1
pop edi
ret 4
loc_52df32:
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b733ba], 0
je near ptr loc_52e35b
pop esi
mov al, 1
pop edi
ret 4
loc_52df51:
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b733bc], 0
je near ptr loc_52e35b
pop esi
mov al, 1
pop edi
ret 4
loc_52df70:
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b733be], 0
je near ptr loc_52e35b
pop esi
mov al, 1
pop edi
ret 4
loc_52df8f:
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b733c0], 0
je near ptr loc_52e35b
pop esi
mov al, 1
pop edi
ret 4
loc_52dfae:
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b733c2], 0
je near ptr loc_52e35b
pop esi
mov al, 1
pop edi
ret 4
loc_52dfcd:
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b733c4], 0
je near ptr loc_52e35b
pop esi
mov al, 1
pop edi
ret 4
loc_52dfec:
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b733c6], 0
je near ptr loc_52e35b
pop esi
mov al, 1
pop edi
ret 4
loc_52e00b:
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b733c8], 0
je near ptr loc_52e35b
pop esi
mov al, 1
pop edi
ret 4
loc_52e02a:
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b733ca], 0
je near ptr loc_52e35b
pop esi
mov al, 1
pop edi
ret 4
loc_52e049:
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b733cc], 0
je near ptr loc_52e35b
pop esi
mov al, 1
pop edi
ret 4
loc_52e068:
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b733ce], 0
je near ptr loc_52e35b
pop esi
mov al, 1
pop edi
ret 4
loc_52e087:
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b733d0], 0
je near ptr loc_52e35b
pop esi
mov al, 1
pop edi
ret 4
loc_52e0a6:
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b733d2], 0
je near ptr loc_52e35b
pop esi
mov al, 1
pop edi
ret 4
loc_52e0c5:
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b733d4], 0
je near ptr loc_52e35b
pop esi
mov al, 1
pop edi
ret 4
loc_52e0e4:
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b733d6], 0
je near ptr loc_52e35b
pop esi
mov al, 1
pop edi
ret 4
loc_52e103:
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b733d8], 0
je near ptr loc_52e35b
pop esi
mov al, 1
pop edi
ret 4
loc_52e122:
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b733da], 0
je near ptr loc_52e35b
pop esi
mov al, 1
pop edi
ret 4
loc_52e141:
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b733dc], 0
je near ptr loc_52e35b
pop esi
mov al, 1
pop edi
ret 4
loc_52e160:
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b733de], 0
je near ptr loc_52e35b
pop esi
mov al, 1
pop edi
ret 4
loc_52e17f:
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b733e0], 0
je near ptr loc_52e35b
pop esi
mov al, 1
pop edi
ret 4
loc_52e19e:
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b733e2], 0
je near ptr loc_52e35b
pop esi
mov al, 1
pop edi
ret 4
loc_52e1bd:
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b733e4], 0
je near ptr loc_52e35b
pop esi
mov al, 1
pop edi
ret 4
loc_52e1dc:
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b733e6], 0
je near ptr loc_52e35b
pop esi
mov al, 1
pop edi
ret 4
loc_52e1fb:
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b733e8], 0
je near ptr loc_52e35b
pop esi
mov al, 1
pop edi
ret 4
loc_52e21a:
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b733ea], 0
je near ptr loc_52e35b
pop esi
mov al, 1
pop edi
ret 4
loc_52e239:
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b733ec], 0
je near ptr loc_52e35b
pop esi
mov al, 1
pop edi
ret 4
loc_52e258:
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b733f0], 0
je near ptr loc_52e35b
pop esi
mov al, 1
pop edi
ret 4
loc_52e277:
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b733ee], 0
je near ptr loc_52e35b
pop esi
mov al, 1
pop edi
ret 4
loc_52e296:
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b733f2], 0
je near ptr loc_52e35b
pop esi
mov al, 1
pop edi
ret 4
loc_52e2b5:
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b733f4], 0
je near ptr loc_52e35b
pop esi
mov al, 1
pop edi
ret 4
loc_52e2d4:
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b733f6], 0
je short loc_52e35b
pop esi
mov al, 1
pop edi
ret 4
loc_52e2ef:
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b733f8], 0
je short loc_52e35b
pop esi
mov al, 1
pop edi
ret 4
loc_52e30a:
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b733fa], 0
je short loc_52e35b
pop esi
mov al, 1
pop edi
ret 4
loc_52e325:
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b733fc], 0
je short loc_52e35b
pop esi
mov al, 1
pop edi
ret 4
loc_52e340:
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b733fe], 0
je short loc_52e35b
pop esi
mov al, 1
pop edi
ret 4
loc_52e35b:
pop esi
xor al, al
pop edi
ret 4
mov edi, edi
loc_52e364:
dd offset loc_52de1b
dd offset loc_52e35b
dd offset loc_52e35b
dd offset loc_52e35b
dd offset loc_52e35b
dd offset loc_52e35b
dd offset loc_52e35b
dd offset loc_52e35b
dd offset loc_52e35b
dd offset loc_52e35b
dd offset loc_52e35b
dd offset loc_52e35b
dd offset loc_52e35b
dd offset loc_52de3a
dd offset loc_52de59
dd offset loc_52de78
dd offset loc_52de97
dd offset loc_52deb6
dd offset loc_52ded5
dd offset loc_52def4
dd offset loc_52df13
dd offset loc_52df32
dd offset loc_52df51
dd offset loc_52dfcd
dd offset loc_52dfec
dd offset loc_52e02a
dd offset loc_52e00b
dd offset loc_52e068
dd offset loc_52e087
dd offset loc_52e0a6
dd offset loc_52e0c5
dd offset loc_52e0e4
dd offset loc_52e103
dd offset loc_52dfae
dd offset loc_52e122
dd offset loc_52e141
dd offset loc_52e160
dd offset loc_52e17f
dd offset loc_52e19e
dd offset loc_52e049
dd offset loc_52df70
dd offset loc_52df8f
dd offset loc_52e1bd
dd offset loc_52e1dc
dd offset loc_52e1fb
dd offset loc_52e21a
dd offset loc_52e239
dd offset loc_52e277
dd offset loc_52e258
dd offset loc_52e296
dd offset loc_52e2b5
dd offset loc_52e2d4
dd offset loc_52e2ef
dd offset loc_52e30a
dd offset loc_52e325
dd offset loc_52e340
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
