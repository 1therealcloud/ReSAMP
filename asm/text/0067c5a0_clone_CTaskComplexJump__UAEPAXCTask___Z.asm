.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??_7CTaskComplexJump@@6B@:byte
extern _ZN12CTaskComplexC2Ev:near
extern _ZN5CTasknwEj:near
extern _eh_handler_67c5a0:near
public ?clone@CTaskComplexJump@@UAEPAXCTask@@@Z
public loc_67c5f3
public loc_67c5f5
.text segment byte public use32 'CODE'
?clone@CTaskComplexJump@@UAEPAXCTask@@@Z:
push -1
push offset _eh_handler_67c5a0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push ebp
push esi
push 014h
mov ebp, ecx
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 8], esi
test esi, esi
mov dword ptr [esp + 014h], 0
je short loc_67c5f3
push edi
mov edi, dword ptr [ebp + 0Ch]
mov ecx, esi
call near ptr _ZN12CTaskComplexC2Ev
mov dword ptr [esi + 0Ch], edi
mov dword ptr [esi], offset ??_7CTaskComplexJump@@6B@
mov byte ptr [esi + 010h], 0
mov eax, esi
pop edi
jmp short loc_67c5f5
loc_67c5f3:
xor eax, eax
loc_67c5f5:
mov cl, byte ptr [ebp + 010h]
mov byte ptr [eax + 010h], cl
mov ecx, dword ptr [esp + 0Ch]
pop esi
pop ebp
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h
.text ends
end
