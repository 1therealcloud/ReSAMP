.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi:near
public _ZN9CPathFind4LoadEv
public loc_5d3524
public loc_5d3539
.text segment byte public use32 'CODE'
_ZN9CPathFind4LoadEv:
push ebx
push esi
push edi
mov ebx, ecx
lea edi, [ebx + 03568h]
push 4
push edi
call near ptr _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi
mov eax, dword ptr [edi]
add esp, 8
xor esi, esi
test eax, eax
jle short loc_5d3539
add ebx, 0356Ch
loc_5d3524:
push 01Ch
push ebx
call near ptr _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi
mov eax, dword ptr [edi]
add esp, 8
inc esi
add ebx, 01Ch
cmp esi, eax
jl short loc_5d3524
loc_5d3539:
pop edi
pop esi
mov al, 1
pop ebx
ret
db 090h
.text ends
end
