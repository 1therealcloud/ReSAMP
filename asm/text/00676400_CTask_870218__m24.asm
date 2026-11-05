.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexC2Ev:near
extern _ZN5CTasknwEj:near
extern __vt__CTask_8702E8:byte
extern _eh_handler_676400:near
extern sub_675300:near
public CTask_870218__m24
public loc_676468
.text segment byte public use32 'CODE'
CTask_870218__m24:
push -1
push offset _eh_handler_676400
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 8
push esi
push edi
lea eax, [esp + 8]
push eax
mov edi, ecx
call near ptr sub_675300
push 01Ch
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 0Ch], esi
xor eax, eax
cmp esi, eax
mov dword ptr [esp + 018h], eax
je short loc_676468
push ebx
mov ebx, dword ptr [edi + 010h]
mov edi, dword ptr [edi + 014h]
mov ecx, esi
call near ptr _ZN12CTaskComplexC2Ev
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr [esi + 010h], ebx
mov dword ptr [esi], offset __vt__CTask_8702E8
mov dword ptr [esi + 0Ch], edi
mov dword ptr [esi + 014h], ecx
mov byte ptr [esi + 018h], 1
mov eax, esi
pop ebx
loc_676468:
mov ecx, dword ptr [esp + 010h]
pop edi
pop esi
mov dword ptr fs:[0], ecx
add esp, 014h
ret 4
db 090h,090h,090h,090h,090h
.text ends
end
