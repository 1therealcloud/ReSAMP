.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??_7CTaskSimplePause@@6B@:byte
extern _ZN11CTaskSimpleC2Ev:near
extern _ZN5CTasknwEj:near
extern _eh_handler_6359c0:near
extern sub_6357f0:near
extern unk_c188f0:byte
extern unk_c188fc:byte
extern unk_c18bf0:byte
public CTaskComplexUseScriptedBrain__m20
public loc_6359ef
public loc_635a10
public loc_635a21
public loc_635a2a
public loc_635a38
public loc_635a74
public loc_635a76
.text segment byte public use32 'CODE'
CTaskComplexUseScriptedBrain__m20:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_6359c0
push eax
mov dword ptr fs:[0], esp
push ebx
push esi
mov esi, ecx
mov eax, dword ptr [esi + 018h]
xor ebx, ebx
cmp eax, ebx
push edi
je short loc_6359ef
push eax
call near ptr sub_6357f0
add esp, 4
mov dword ptr [esi + 018h], ebx
loc_6359ef:
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
call dword ptr [eax + 010h]
cmp eax, 0709h
je short loc_635a74
mov edi, dword ptr [esp + 01Ch]
xor ecx, ecx
xor edx, edx
mov eax, offset unk_c188f0
jmp short loc_635a10
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_635a10:
cmp dword ptr [eax], edi
je short loc_635a21
add eax, 010h
inc edx
cmp eax, offset unk_c18bf0
jl short loc_635a10
jmp short loc_635a2a
loc_635a21:
shl edx, 4
mov ecx, dword ptr [edx + unk_c188fc]
loc_635a2a:
cmp ecx, ebx
mov dword ptr [esi + 018h], ecx
je short loc_635a38
mov edx, dword ptr [ecx]
call dword ptr [edx + 4]
jmp short loc_635a76
loc_635a38:
push 018h
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 01Ch], esi
cmp esi, ebx
mov dword ptr [esp + 014h], ebx
je short loc_635a74
mov ecx, esi
call near ptr _ZN11CTaskSimpleC2Ev
mov dword ptr [esi], offset ??_7CTaskSimplePause@@6B@
mov dword ptr [esi + 8], ebx
mov dword ptr [esi + 0Ch], ebx
mov byte ptr [esi + 010h], bl
mov byte ptr [esi + 011h], bl
mov dword ptr [esi + 014h], 07D0h
mov eax, esi
jmp short loc_635a76
loc_635a74:
xor eax, eax
loc_635a76:
mov ecx, dword ptr [esp + 0Ch]
pop edi
pop esi
mov dword ptr fs:[0], ecx
pop ebx
add esp, 0Ch
ret 4
db 090h,090h,090h,090h,090h,090h
.text ends
end
