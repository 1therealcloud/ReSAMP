.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexC2Ev:near
extern _ZN5CTasknwEj:near
extern __vt__CTask_86FB5C:byte
extern _eh_handler_662290:near
public CTask_86FB5C__clone
public loc_6622df
.text segment byte public use32 'CODE'
CTask_86FB5C__clone:
push -1
push offset _eh_handler_662290
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push edi
push 014h
mov edi, ecx
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 8], esi
xor eax, eax
cmp esi, eax
mov dword ptr [esp + 014h], eax
je short loc_6622df
push ebx
mov bl, byte ptr [edi + 0Ch]
mov ecx, esi
call near ptr _ZN12CTaskComplexC2Ev
mov byte ptr [esi + 0Ch], bl
mov dword ptr [esi], offset __vt__CTask_86FB5C
mov byte ptr [esi + 0Dh], 0
mov eax, esi
pop ebx
loc_6622df:
mov ecx, dword ptr [esp + 0Ch]
pop edi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
.text ends
end
