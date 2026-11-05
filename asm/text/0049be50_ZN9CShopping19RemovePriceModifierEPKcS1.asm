.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CShopping19RemovePriceModifierEj:near
extern _ZN9CShopping23GetPriceSectionFromNameEPKc:near
extern _ZN9CShopping6GetKeyEPKci:near
public _ZN9CShopping19RemovePriceModifierEPKcS1_
.text segment byte public use32 'CODE'
_ZN9CShopping19RemovePriceModifierEPKcS1_:
mov eax, dword ptr [esp + 8]
push eax
call near ptr _ZN9CShopping23GetPriceSectionFromNameEPKc
mov ecx, dword ptr [esp + 8]
push eax
push ecx
call near ptr _ZN9CShopping6GetKeyEPKci
push eax
call near ptr _ZN9CShopping19RemovePriceModifierEj
add esp, 010h
ret
db 090h
.text ends
end
