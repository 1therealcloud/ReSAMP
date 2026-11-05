.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17CTheCarGenerators14ProcessCounterE:byte
extern _ZN17CTheCarGenerators17CarGeneratorArrayE:byte
extern _ZN17CTheCarGenerators18NumOfCarGeneratorsE:byte
extern _ZN17CTheCarGenerators21m_SpecialPlateHandlerE:byte
extern _ZN17CTheCarGenerators34GenerateEvenIfPlayerIsCloseCounterE:byte
extern _ZN17CTheCarGenerators4InitEv:near
extern _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi:near
extern unk_c279d8:byte
public _ZN17CTheCarGenerators4LoadEv
public loc_5d39f0
public loc_5d3a21
public loc_5d3a2e
public loc_5d3a47
.text segment byte public use32 'CODE'
_ZN17CTheCarGenerators4LoadEv:
push ecx
push esi
push edi
call near ptr _ZN17CTheCarGenerators4InitEv
push 4
push offset _ZN17CTheCarGenerators18NumOfCarGeneratorsE
call near ptr _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi
push 1
push offset _ZN17CTheCarGenerators14ProcessCounterE
call near ptr _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi
push 1
push offset _ZN17CTheCarGenerators34GenerateEvenIfPlayerIsCloseCounterE
call near ptr _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi
mov eax, dword ptr ds:[_ZN17CTheCarGenerators18NumOfCarGeneratorsE]
add esp, 018h
xor esi, esi
test eax, eax
jle short loc_5d3a2e
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_5d39f0:
lea eax, [esp + 8]
push 2
push eax
call near ptr _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi
mov ax, word ptr [esp + 010h]
add esp, 8
cmp ax, 01F4h
jae short loc_5d3a21
movzx ecx, ax
shl ecx, 5
add ecx, offset _ZN17CTheCarGenerators17CarGeneratorArrayE
push 020h
push ecx
call near ptr _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi
add esp, 8
loc_5d3a21:
mov eax, dword ptr ds:[_ZN17CTheCarGenerators18NumOfCarGeneratorsE]
inc esi
movzx edx, si
cmp edx, eax
jl short loc_5d39f0
loc_5d3a2e:
push 4
push offset _ZN17CTheCarGenerators21m_SpecialPlateHandlerE
call near ptr _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi
add esp, 8
mov esi, offset unk_c279d8
mov edi, 0Fh
loc_5d3a47:
push 010h
push esi
call near ptr _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi
add esp, 8
add esi, 010h
dec edi
jne short loc_5d3a47
pop edi
mov al, 1
pop esi
pop ecx
ret
db 090h,090h
.text ends
end
