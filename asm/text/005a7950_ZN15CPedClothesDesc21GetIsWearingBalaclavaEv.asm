.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CKeyGen15GetUppercaseKeyEPKc:near
extern aBalaclava:byte
public _ZN15CPedClothesDesc21GetIsWearingBalaclavaEv
.text segment byte public use32 'CODE'
_ZN15CPedClothesDesc21GetIsWearingBalaclavaEv:
push esi
mov esi, dword ptr [ecx + 024h]
push offset aBalaclava
call near ptr _ZN7CKeyGen15GetUppercaseKeyEPKc
add esp, 4
cmp esi, eax
sete al
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
