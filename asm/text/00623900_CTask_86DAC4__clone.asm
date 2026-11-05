.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTask_86DAC4__constructor:near
extern _ZN12CTaskComplexC2Ev:near
extern _ZN5CTasknwEj:near
extern __vt__CTask_86DAC4:byte
extern _eh_handler_623900:near
public CTask_86DAC4__clone
public loc_623971
public loc_623984
public loc_6239b9
.text segment byte public use32 'CODE'
CTask_86DAC4__clone:
push -1
push offset _eh_handler_623900
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push edi
mov edi, ecx
mov eax, dword ptr [edi + 0Ch]
test eax, eax
jl short loc_623984
push esi
push 018h
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 8], esi
test esi, esi
mov dword ptr [esp + 014h], 0
je short loc_623971
mov edi, dword ptr [edi + 0Ch]
mov ecx, esi
call near ptr _ZN12CTaskComplexC2Ev
mov dword ptr [esi + 0Ch], edi
mov dword ptr [esi], offset __vt__CTask_86DAC4
mov dword ptr [esi + 010h], 0
mov dword ptr [esi + 014h], 0
mov eax, esi
pop esi
pop edi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_623971:
pop esi
xor eax, eax
pop edi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_623984:
push 018h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 4], eax
test eax, eax
mov dword ptr [esp + 010h], 1
je short loc_6239b9
mov ecx, dword ptr [edi + 010h]
push ecx
mov ecx, eax
call near ptr CTask_86DAC4__constructor
pop edi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_6239b9:
mov ecx, dword ptr [esp + 8]
xor eax, eax
pop edi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h
.text ends
end
