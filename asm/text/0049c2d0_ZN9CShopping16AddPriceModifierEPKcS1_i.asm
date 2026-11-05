.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CShopping16AddPriceModifierEji:near
extern _ZN9CShopping23GetPriceSectionFromNameEPKc:near
extern _ZN9CShopping6GetKeyEPKci:near
public _ZN9CShopping16AddPriceModifierEPKcS1_i
.text segment byte public use32 'CODE'
_ZN9CShopping16AddPriceModifierEPKcS1_i:
mov eax, dword ptr [esp + 8]
push eax
call near ptr _ZN9CShopping23GetPriceSectionFromNameEPKc
mov ecx, dword ptr [esp + 8]
push eax
push ecx
call near ptr _ZN9CShopping6GetKeyEPKci
mov edx, dword ptr [esp + 018h]
push edx
push eax
call near ptr _ZN9CShopping16AddPriceModifierEji
add esp, 014h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
