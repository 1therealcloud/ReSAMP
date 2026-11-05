.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN13CAcquaintance16SetAcquaintancesEij:near
extern _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi:near
extern _ZN8CPedType13ms_apPedTypesE:byte
public _ZN8CPedType4LoadEv
public loc_5d3d15
public loc_5d3d17
.text segment byte public use32 'CODE'
_ZN8CPedType4LoadEv:
push ecx
push esi
push edi
xor edi, edi
loc_5d3d15:
xor esi, esi
loc_5d3d17:
lea eax, [esp + 8]
push 4
push eax
call near ptr _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi
mov ecx, dword ptr [esp + 010h]
mov edx, dword ptr ds:[_ZN8CPedType13ms_apPedTypesE]
add esp, 8
push ecx
push esi
lea ecx, [edi + edx*1]
call near ptr _ZN13CAcquaintance16SetAcquaintancesEij
inc esi
cmp esi, 5
jb short loc_5d3d17
add edi, 014h
cmp edi, 0280h
jb short loc_5d3d15
pop edi
mov al, 1
pop esi
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
