.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPedAcquaintance__destructor:near
extern _ZN8CPedType13ms_apPedTypesE:byte
extern _ZdaPv:near
extern __vector_destructor:near
public _ZN8CPedType8ShutdownEv
public loc_608b28
.text segment byte public use32 'CODE'
_ZN8CPedType8ShutdownEv:
mov eax, dword ptr ds:[_ZN8CPedType13ms_apPedTypesE]
test eax, eax
je short loc_608b28
mov ecx, dword ptr [eax - 4]
push esi
lea esi, [eax - 4]
push offset CPedAcquaintance__destructor
push ecx
push 014h
push eax
call near ptr __vector_destructor
push esi
call near ptr _ZdaPv
add esp, 4
pop esi
loc_608b28:
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
