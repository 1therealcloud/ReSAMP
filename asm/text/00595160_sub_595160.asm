.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CAnimManager18RemoveAnimBlockRefEi:near
extern _ZN12CAnimManager22GetAnimationBlockIndexEPKc:near
extern aInt_house:byte
extern aInt_office:byte
extern aInt_shop:byte
public sub_595160
public loc_595199
public loc_5951bd
public loc_5951e1
public loc_5951f5
.text segment byte public use32 'CODE'
sub_595160:
push ecx
push esi
mov esi, ecx
mov al, byte ptr [esi + 0BAh]
test al, al
je near ptr loc_5951f5
mov al, byte ptr [esi + 0Eh]
test al, al
jne short loc_595199
push offset aInt_house
call near ptr _ZN12CAnimManager22GetAnimationBlockIndexEPKc
add esp, 4
push eax
call near ptr _ZN12CAnimManager18RemoveAnimBlockRefEi
add esp, 4
mov byte ptr [esi + 0BAh], 0
pop esi
pop ecx
ret
loc_595199:
cmp al, 1
jne short loc_5951bd
push offset aInt_shop
call near ptr _ZN12CAnimManager22GetAnimationBlockIndexEPKc
add esp, 4
push eax
call near ptr _ZN12CAnimManager18RemoveAnimBlockRefEi
add esp, 4
mov byte ptr [esi + 0BAh], 0
pop esi
pop ecx
ret
loc_5951bd:
cmp al, 2
jne short loc_5951e1
push offset aInt_office
call near ptr _ZN12CAnimManager22GetAnimationBlockIndexEPKc
add esp, 4
push eax
call near ptr _ZN12CAnimManager18RemoveAnimBlockRefEi
add esp, 4
mov byte ptr [esi + 0BAh], 0
pop esi
pop ecx
ret
loc_5951e1:
mov eax, dword ptr [esp + 4]
push eax
call near ptr _ZN12CAnimManager18RemoveAnimBlockRefEi
add esp, 4
mov byte ptr [esi + 0BAh], 0
loc_5951f5:
pop esi
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
