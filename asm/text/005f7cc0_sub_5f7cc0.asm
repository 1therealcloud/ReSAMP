.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CEventPlayerCommand__ctor:near
extern _ZN16CEventGroupEventC2EP4CPedP6CEvent:near
extern _ZN16CEventGroupEventD2Ev:near
extern _ZN21CPedGroupIntelligence8AddEventER6CEvent:near
extern _ZN4CPed3SayEtjfhhh:near
extern _ZN6CEventnwEj:near
extern __vt__CEventPlayerCommandToGroup:byte
extern _eh_handler_5f7cc0:near
public sub_5f7cc0
public loc_5f7d0f
public loc_5f7d11
public loc_5f7d6e
public loc_5f7d80
public loc_5f7d87
.text segment byte public use32 'CODE'
sub_5f7cc0:
push -1
push offset _eh_handler_5f7cc0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 018h
push ebx
push esi
push edi
push 01Ch
mov edi, ecx
call near ptr _ZN6CEventnwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 0Ch], esi
test esi, esi
mov ebx, dword ptr [esp + 038h]
mov dword ptr [esp + 02Ch], 0
je short loc_5f7d0f
push ebx
push 0
mov ecx, esi
call near ptr CEventPlayerCommand__ctor
mov dword ptr [esi], offset __vt__CEventPlayerCommandToGroup
jmp short loc_5f7d11
loc_5f7d0f:
xor esi, esi
loc_5f7d11:
push esi
mov esi, dword ptr [esp + 038h]
push esi
lea ecx, [esp + 018h]
mov dword ptr [esp + 034h], 0FFFFFFFFh
call near ptr _ZN16CEventGroupEventC2EP4CPedP6CEvent
lea eax, [esp + 010h]
push eax
lea ecx, [edi + 030h]
mov dword ptr [esp + 030h], 1
call near ptr _ZN21CPedGroupIntelligence8AddEventER6CEvent
test al, al
je short loc_5f7d87
test ebx, ebx
je short loc_5f7d87
mov eax, dword ptr [ebx + 0598h]
cmp eax, 8
je short loc_5f7d87
cmp eax, 7
jl short loc_5f7d6e
cmp eax, 010h
jg short loc_5f7d6e
push 0
push 0
push 0
push 03F800000h
push 0
push 093h
jmp short loc_5f7d80
loc_5f7d6e:
push 0
push 0
push 0
push 03F800000h
push 0
push 094h
loc_5f7d80:
mov ecx, esi
call near ptr _ZN4CPed3SayEtjfhhh
loc_5f7d87:
lea ecx, [esp + 010h]
mov dword ptr [esp + 02Ch], 0FFFFFFFFh
call near ptr _ZN16CEventGroupEventD2Ev
mov ecx, dword ptr [esp + 024h]
pop edi
pop esi
pop ebx
mov dword ptr fs:[0], ecx
add esp, 024h
ret 8
db 090h,090h,090h,090h
.text ends
end
