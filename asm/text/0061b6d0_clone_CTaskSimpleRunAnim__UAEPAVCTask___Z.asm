.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleC2Ev:near
extern _ZN5CTasknwEj:near
extern _ZTV18CTaskSimpleRunAnim:byte
extern _eh_handler_61b6d0:near
public ?clone@CTaskSimpleRunAnim@@UAEPAVCTask@@@Z
public loc_61b75a
.text segment byte public use32 'CODE'
?clone@CTaskSimpleRunAnim@@UAEPAVCTask@@@Z:
push -1
push offset _eh_handler_61b6d0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 8
push esi
push edi
push 020h
mov edi, ecx
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 0Ch], esi
xor eax, eax
cmp esi, eax
mov dword ptr [esp + 018h], eax
je short loc_61b75a
mov eax, dword ptr [edi + 018h]
push ebx
mov bl, byte ptr [edi + 0Ch]
push ebp
mov ebp, dword ptr [edi + 014h]
mov edi, dword ptr [edi + 010h]
and bl, 4
mov ecx, esi
shr bl, 2
mov dword ptr [esp + 010h], eax
call near ptr _ZN11CTaskSimpleC2Ev
mov cl, byte ptr [esi + 0Ch]
mov edx, dword ptr [esp + 010h]
and bl, 1
shl bl, 2
and cl, 0F8h
or bl, cl
mov dword ptr [esi + 014h], ebp
pop ebp
mov byte ptr [esi + 0Ch], bl
mov dword ptr [esi + 8], 0
mov dword ptr [esi], offset _ZTV18CTaskSimpleRunAnim
mov dword ptr [esi + 010h], edi
mov dword ptr [esi + 018h], edx
mov word ptr [esi + 01Ch], 0190h
mov eax, esi
pop ebx
loc_61b75a:
mov ecx, dword ptr [esp + 010h]
pop edi
pop esi
mov dword ptr fs:[0], ecx
add esp, 014h
ret
db 090h,090h,090h,090h,090h
.text ends
end
