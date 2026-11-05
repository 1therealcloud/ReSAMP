.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??_7CTaskSimplePause@@6B@:byte
extern _ZN11CTaskSimpleC2Ev:near
extern _ZN5CTasknwEj:near
extern _eh_handler_635a90:near
extern unk_c188f0:byte
extern unk_c188fc:byte
extern unk_c18bf0:byte
public CTaskComplexUseScriptedBrain__m24
public loc_635ab4
public loc_635ac5
public loc_635ad2
public loc_635b22
public loc_635b37
.text segment byte public use32 'CODE'
CTaskComplexUseScriptedBrain__m24:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_635a90
push eax
mov dword ptr fs:[0], esp
push ebx
push esi
mov esi, dword ptr [esp + 018h]
xor ebx, ebx
xor edx, edx
mov eax, offset unk_c188f0
loc_635ab4:
cmp dword ptr [eax], esi
je short loc_635ac5
add eax, 010h
inc edx
cmp eax, offset unk_c18bf0
jl short loc_635ab4
jmp short loc_635ad2
loc_635ac5:
shl edx, 4
mov edx, dword ptr [edx + unk_c188fc]
cmp edx, ebx
jne short loc_635b37
loc_635ad2:
push 018h
mov dword ptr [ecx + 018h], ebx
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 018h], esi
cmp esi, ebx
mov dword ptr [esp + 010h], ebx
je short loc_635b22
mov ecx, esi
call near ptr _ZN11CTaskSimpleC2Ev
mov dword ptr [esi], offset ??_7CTaskSimplePause@@6B@
mov dword ptr [esi + 8], ebx
mov dword ptr [esi + 0Ch], ebx
mov byte ptr [esi + 010h], bl
mov byte ptr [esi + 011h], bl
mov dword ptr [esi + 014h], 07D0h
mov eax, esi
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop esi
pop ebx
add esp, 0Ch
ret 4
loc_635b22:
xor eax, eax
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop esi
pop ebx
add esp, 0Ch
ret 4
loc_635b37:
mov dword ptr [ecx + 018h], edx
mov eax, dword ptr [edx]
mov ecx, edx
call dword ptr [eax + 4]
mov ecx, dword ptr [esp + 8]
pop esi
mov dword ptr fs:[0], ecx
pop ebx
add esp, 0Ch
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
