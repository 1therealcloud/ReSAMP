.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleC2Ev:near
extern _ZN5CTasknwEj:near
extern __vt__CTaskSimpleJumpLaunch:byte
extern _eh_handler_67c510:near
public CTaskSimpleJumpLaunch__clone
public loc_67c57b
public loc_67c57d
.text segment byte public use32 'CODE'
CTaskSimpleJumpLaunch__clone:
push -1
push offset _eh_handler_67c510
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 8
push ebx
push esi
push edi
push 02Ch
mov edi, ecx
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 010h], esi
xor ebx, ebx
cmp esi, ebx
mov dword ptr [esp + 01Ch], ebx
je short loc_67c57b
mov al, byte ptr [edi + 024h]
mov ecx, esi
mov byte ptr [esp + 0Ch], al
call near ptr _ZN11CTaskSimpleC2Ev
mov cl, byte ptr [esp + 0Ch]
mov dword ptr [esi], offset __vt__CTaskSimpleJumpLaunch
mov dword ptr [esi + 01Ch], ebx
mov byte ptr [esi + 020h], bl
mov byte ptr [esi + 021h], bl
mov byte ptr [esi + 022h], bl
mov byte ptr [esi + 023h], bl
mov byte ptr [esi + 024h], cl
mov byte ptr [esi + 025h], bl
mov dword ptr [esi + 028h], ebx
mov eax, esi
jmp short loc_67c57d
loc_67c57b:
xor eax, eax
loc_67c57d:
mov dl, byte ptr [edi + 025h]
mov ecx, dword ptr [esp + 014h]
pop edi
pop esi
mov byte ptr [eax + 025h], dl
pop ebx
mov dword ptr fs:[0], ecx
add esp, 014h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
