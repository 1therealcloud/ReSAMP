.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPedAcquaintance__constructor:near
extern CPedAcquaintance__destructor:near
extern _ZN8CPedType11LoadPedDataEv:near
extern _ZN8CPedType13ms_apPedTypesE:byte
extern _Znaj:near
extern __vector_constructor:near
extern _eh_handler_608e40:near
public _ZN8CPedType10InitialiseEv
public loc_608e93
public loc_608e95
public loc_608ea6
.text segment byte public use32 'CODE'
_ZN8CPedType10InitialiseEv:
push -1
push offset _eh_handler_608e40
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push 0284h
call near ptr _Znaj
add esp, 4
mov dword ptr [esp + 4], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_608e93
push offset CPedAcquaintance__destructor
push offset CPedAcquaintance__constructor
push 020h
lea esi, [eax + 4]
push 014h
push esi
mov dword ptr [eax], 020h
call near ptr __vector_constructor
jmp short loc_608e95
loc_608e93:
xor esi, esi
loc_608e95:
mov dword ptr ds:[_ZN8CPedType13ms_apPedTypesE], esi
mov dword ptr [esp + 010h], 0FFFFFFFFh
xor ecx, ecx
pop esi
loc_608ea6:
mov eax, dword ptr ds:[_ZN8CPedType13ms_apPedTypesE]
add eax, ecx
xor edx, edx
mov dword ptr [eax], edx
mov dword ptr [eax + 4], edx
mov dword ptr [eax + 8], edx
add ecx, 014h
cmp ecx, 0280h
mov dword ptr [eax + 0Ch], edx
mov dword ptr [eax + 010h], edx
jl short loc_608ea6
call near ptr _ZN8CPedType11LoadPedDataEv
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h
.text ends
end
