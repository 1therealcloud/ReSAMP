.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN28CPedDamageResponseCalculatorC2EPK7CEntityf11eWeaponType14ePedPieceTypesb
.text segment byte public use32 'CODE'
_ZN28CPedDamageResponseCalculatorC2EPK7CEntityf11eWeaponType14ePedPieceTypesb:
mov edx, dword ptr [esp + 8]
mov eax, ecx
mov ecx, dword ptr [esp + 4]
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 010h]
mov dword ptr [eax + 4], edx
mov edx, dword ptr [esp + 0Ch]
mov dword ptr [eax + 8], ecx
mov cl, byte ptr [esp + 014h]
mov dword ptr [eax + 0Ch], edx
mov byte ptr [eax + 010h], cl
ret 014h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
