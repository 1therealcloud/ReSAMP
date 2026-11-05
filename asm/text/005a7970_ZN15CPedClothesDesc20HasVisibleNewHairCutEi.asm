.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CKeyGen15GetUppercaseKeyEPKc:near
extern aAfro:byte
extern aBalaclava:byte
extern aHead:byte
public _ZN15CPedClothesDesc20HasVisibleNewHairCutEi
public loc_5a79be
public loc_5a79c5
.text segment byte public use32 'CODE'
_ZN15CPedClothesDesc20HasVisibleNewHairCutEi:
push esi
push edi
mov esi, ecx
mov edi, dword ptr [esi + 024h]
push offset aBalaclava
call near ptr _ZN7CKeyGen15GetUppercaseKeyEPKc
add esp, 4
cmp edi, eax
je short loc_5a79be
mov edi, dword ptr [esi + 4]
push offset aHead
call near ptr _ZN7CKeyGen15GetUppercaseKeyEPKc
add esp, 4
cmp edi, eax
je short loc_5a79be
mov eax, dword ptr [esi + 020h]
test eax, eax
jne short loc_5a79be
cmp dword ptr [esp + 0Ch], 1
jne short loc_5a79c5
mov esi, dword ptr [esi + 4]
push offset aAfro
call near ptr _ZN7CKeyGen15GetUppercaseKeyEPKc
add esp, 4
cmp esi, eax
je short loc_5a79c5
loc_5a79be:
pop edi
xor al, al
pop esi
ret 4
loc_5a79c5:
pop edi
mov al, 1
pop esi
ret 4
db 090h,090h,090h,090h
.text ends
end
