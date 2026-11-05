.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CKeyGen15GetUppercaseKeyEPKc:near
public _ZN15CPedClothesDesc8SetModelEPKci
public loc_5a7941
.text segment byte public use32 'CODE'
_ZN15CPedClothesDesc8SetModelEPKci:
mov eax, dword ptr [esp + 4]
push esi
mov esi, ecx
xor ecx, ecx
test eax, eax
je short loc_5a7941
push eax
call near ptr _ZN7CKeyGen15GetUppercaseKeyEPKc
mov ecx, dword ptr [esp + 010h]
add esp, 4
mov dword ptr [esi + ecx*4], eax
pop esi
ret 8
loc_5a7941:
mov edx, dword ptr [esp + 0Ch]
mov dword ptr [esi + edx*4], ecx
pop esi
ret 8
db 090h,090h,090h,090h
.text ends
end
