.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CPedType13ms_apPedTypesE:byte
public clearPedAcquaintance
.text segment byte public use32 'CODE'
clearPedAcquaintance:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr [esp + 4]
lea edx, [ecx + eax*4]
mov ecx, dword ptr ds:[_ZN8CPedType13ms_apPedTypesE]
add eax, edx
mov dword ptr [ecx + eax*4], 0
ret
db 090h,090h,090h,090h,090h
.text ends
end
