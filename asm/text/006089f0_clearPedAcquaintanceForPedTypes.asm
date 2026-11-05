.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CPedType13ms_apPedTypesE:byte
public clearPedAcquaintanceForPedTypes
public loc_608a17
.text segment byte public use32 'CODE'
clearPedAcquaintanceForPedTypes:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr ds:[_ZN8CPedType13ms_apPedTypesE]
lea eax, [eax + eax*4]
push esi
mov esi, dword ptr [esp + 8]
lea ecx, [ecx + eax*4]
mov edx, dword ptr [ecx + esi*4]
mov eax, dword ptr [esp + 010h]
db 085h,0D0h ; test eax, edx
je short loc_608a17
not eax
and eax, edx
mov dword ptr [ecx + esi*4], eax
loc_608a17:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
