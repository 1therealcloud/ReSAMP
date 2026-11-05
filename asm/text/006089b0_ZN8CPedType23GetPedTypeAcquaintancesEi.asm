.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CPedType13ms_apPedTypesE:byte
public _ZN8CPedType23GetPedTypeAcquaintancesEi
.text segment byte public use32 'CODE'
_ZN8CPedType23GetPedTypeAcquaintancesEi:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr ds:[_ZN8CPedType13ms_apPedTypesE]
lea eax, [eax + eax*4]
lea eax, [ecx + eax*4]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
