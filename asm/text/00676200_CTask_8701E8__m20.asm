.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexC2Ev:near
extern _ZN5CTasknwEj:near
extern __vt__CTask_8702E8:byte
extern _eh_handler_676200:near
extern sub_6750a0:near
public CTask_8701E8__m20
public loc_67628c
.text segment byte public use32 'CODE'
CTask_8701E8__m20:
push -1
push offset _eh_handler_676200
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
mov eax, dword ptr [esp + 014h]
push esi
push edi
mov edi, ecx
or dword ptr [eax + 0474h], 080h
lea ecx, [esp + 01Ch]
push ecx
push eax
mov ecx, edi
call near ptr sub_6750a0
push 01Ch
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 8], esi
test esi, esi
mov dword ptr [esp + 014h], 0
je short loc_67628c
push ebp
mov ebp, dword ptr [edi + 010h]
mov edi, dword ptr [edi + 014h]
mov ecx, esi
call near ptr _ZN12CTaskComplexC2Ev
mov edx, dword ptr [esp + 020h]
mov dword ptr [esi + 010h], ebp
pop ebp
mov dword ptr [esi + 0Ch], edi
pop edi
mov dword ptr [esi], offset __vt__CTask_8702E8
mov dword ptr [esi + 014h], edx
mov byte ptr [esi + 018h], 0
mov eax, esi
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
loc_67628c:
mov ecx, dword ptr [esp + 0Ch]
pop edi
xor eax, eax
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
