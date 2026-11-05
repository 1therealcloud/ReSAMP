.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi:near
extern _ZN8CPedType13ms_apPedTypesE:byte
extern _ZNK13CAcquaintance16GetAcquaintancesEi:near
public _ZN8CPedType4SaveEv
public loc_5d3cd5
public loc_5d3cd7
.text segment byte public use32 'CODE'
_ZN8CPedType4SaveEv:
push ecx
push esi
push edi
xor edi, edi
loc_5d3cd5:
xor esi, esi
loc_5d3cd7:
mov eax, dword ptr ds:[_ZN8CPedType13ms_apPedTypesE]
push esi
lea ecx, [edi + eax*1]
call near ptr _ZNK13CAcquaintance16GetAcquaintancesEi
lea ecx, [esp + 8]
push 4
push ecx
mov dword ptr [esp + 010h], eax
call near ptr _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi
add esp, 8
inc esi
cmp esi, 5
jb short loc_5d3cd7
add edi, 014h
cmp edi, 0280h
jb short loc_5d3cd5
pop edi
mov al, 1
pop esi
pop ecx
ret
db 090h
.text ends
end
