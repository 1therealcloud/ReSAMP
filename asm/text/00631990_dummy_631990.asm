.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskSimpleMoveAchieveHeading__ctor:near
extern _ZN12CTaskComplexC2Ev:near
extern _ZN5CTasknwEj:near
extern __vt__CTask_86DF98:byte
extern _eh_handler_631990:near
extern unk_86fc7c:byte
extern unk_86fc80:byte
public dummy_631990
public loc_6319c9
public loc_6319cb
public loc_6319de
public loc_631a20
.text segment byte public use32 'CODE'
dummy_631990:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_631990
push eax
mov dword ptr fs:[0], esp
push ebx
push esi
mov esi, ecx
mov ecx, dword ptr [esp + 018h]
xor ebx, ebx
xor eax, eax
cmp ecx, 0E0h
je short loc_631a20
cmp ecx, 0386h
je short loc_6319de
cmp ecx, 0516h
jne short loc_6319cb
loc_6319c9:
xor eax, eax
loc_6319cb:
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop esi
pop ebx
add esp, 0Ch
ret 4
loc_6319de:
push 018h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
cmp eax, ebx
mov dword ptr [esp + 010h], ebx
je short loc_6319c9
mov ecx, dword ptr ds:[unk_86fc80]
mov edx, dword ptr ds:[unk_86fc7c]
push ecx
mov ecx, dword ptr [esi + 010h]
push edx
push ecx
mov ecx, eax
call near ptr CTaskSimpleMoveAchieveHeading__ctor
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop esi
pop ebx
add esp, 0Ch
ret 4
loc_631a20:
push 018h
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 018h], esi
cmp esi, ebx
mov dword ptr [esp + 010h], 1
je short loc_6319c9
mov ecx, esi
call near ptr _ZN12CTaskComplexC2Ev
mov ecx, dword ptr [esp + 8]
mov dword ptr [esi], offset __vt__CTask_86DF98
mov dword ptr [esi + 0Ch], ebx
mov dword ptr [esi + 010h], ebx
mov byte ptr [esi + 014h], bl
mov byte ptr [esi + 015h], bl
mov eax, esi
pop esi
mov dword ptr fs:[0], ecx
pop ebx
add esp, 0Ch
ret 4
db 090h,090h,090h,090h,090h,090h
.text ends
end
