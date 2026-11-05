.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexC2Ev:near
extern _ZN5CTasknwEj:near
extern __vt__CTask_8702E8:byte
extern _eh_handler_676350:near
extern sub_675300:near
public CTask_870218__m20
public loc_6763e1
.text segment byte public use32 'CODE'
CTask_870218__m20:
push -1
push offset _eh_handler_676350
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
mov eax, dword ptr [esp + 014h]
push ebp
mov ebp, dword ptr [eax + 0474h]
push esi
or ebp, 080h
push edi
mov dword ptr [eax + 0474h], ebp
lea eax, [esp + 020h]
push eax
mov edi, ecx
call near ptr sub_675300
push 01Ch
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 0Ch], esi
test esi, esi
mov dword ptr [esp + 018h], 0
je short loc_6763e1
mov ebp, dword ptr [edi + 010h]
mov edi, dword ptr [edi + 014h]
mov ecx, esi
call near ptr _ZN12CTaskComplexC2Ev
mov ecx, dword ptr [esp + 020h]
mov dword ptr [esi + 0Ch], edi
pop edi
mov dword ptr [esi + 010h], ebp
mov dword ptr [esi], offset __vt__CTask_8702E8
mov dword ptr [esi + 014h], ecx
mov byte ptr [esi + 018h], 0
mov eax, esi
pop esi
pop ebp
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
loc_6763e1:
mov ecx, dword ptr [esp + 010h]
pop edi
pop esi
xor eax, eax
pop ebp
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
