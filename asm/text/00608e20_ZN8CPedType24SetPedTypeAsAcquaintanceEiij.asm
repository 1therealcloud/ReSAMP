.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN13CAcquaintance17SetAsAcquaintanceEij:near
extern _ZN8CPedType13ms_apPedTypesE:byte
public _ZN8CPedType24SetPedTypeAsAcquaintanceEiij
.text segment byte public use32 'CODE'
_ZN8CPedType24SetPedTypeAsAcquaintanceEiij:
mov eax, dword ptr [esp + 0Ch]
mov ecx, dword ptr [esp + 4]
push eax
mov eax, dword ptr [esp + 0Ch]
lea edx, [eax + eax*4]
mov eax, dword ptr ds:[_ZN8CPedType13ms_apPedTypesE]
push ecx
lea ecx, [eax + edx*4]
call near ptr _ZN13CAcquaintance17SetAsAcquaintanceEij
ret
db 090h
.text ends
end
