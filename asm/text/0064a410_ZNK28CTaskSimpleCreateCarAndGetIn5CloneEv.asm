.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleC2Ev:near
extern _ZN5CTasknwEj:near
extern _ZTV28CTaskSimpleCreateCarAndGetIn:byte
extern _eh_handler_64a410:near
public _ZNK28CTaskSimpleCreateCarAndGetIn5CloneEv
public loc_64a493
.text segment byte public use32 'CODE'
_ZNK28CTaskSimpleCreateCarAndGetIn5CloneEv:
push -1
push offset _eh_handler_64a410
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push ebx
push esi
push edi
push 034h
mov edi, ecx
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 0Ch], esi
xor ebx, ebx
cmp esi, ebx
mov dword ptr [esp + 018h], ebx
je short loc_64a493
push ebp
mov ebp, dword ptr [edi + 014h]
mov ecx, esi
call near ptr _ZN11CTaskSimpleC2Ev
mov dword ptr [esi], offset _ZTV28CTaskSimpleCreateCarAndGetIn
add edi, 8
mov ecx, dword ptr [edi]
lea eax, [esi + 8]
mov dword ptr [eax], ecx
mov edx, dword ptr [edi + 4]
mov dword ptr [eax + 4], edx
mov ecx, dword ptr [edi + 8]
mov dword ptr [esi + 014h], ebp
mov dword ptr [esi + 018h], ebx
mov dword ptr [eax + 8], ecx
pop ebp
pop edi
mov dword ptr [esi + 028h], ebx
mov dword ptr [esi + 02Ch], ebx
mov byte ptr [esi + 030h], bl
mov byte ptr [esi + 031h], bl
mov eax, esi
pop esi
pop ebx
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_64a493:
mov ecx, dword ptr [esp + 010h]
pop edi
pop esi
xor eax, eax
pop ebx
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
