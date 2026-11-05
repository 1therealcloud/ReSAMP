.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN13CEventHandler24ComputeEventResponseTaskEP6CEventP5CTask:near
extern _eh_handler_4c4220:near
extern sub_4c3790:near
public _ZN13CEventHandler24ComputeEventResponseTaskERK4CPedRK6CEvent
public loc_4c429b
public loc_4c42ba
public loc_4c42c8
public loc_4c42d6
.text segment byte public use32 'CODE'
_ZN13CEventHandler24ComputeEventResponseTaskERK4CPedRK6CEvent:
push -1
push offset _eh_handler_4c4220
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 034h
mov eax, dword ptr [esp + 044h]
push ebx
xor ebx, ebx
push esi
xor esi, esi
mov dword ptr [esp + 8], eax
mov dword ptr [esp + 0Ch], ebx
mov dword ptr [esp + 010h], ebx
mov dword ptr [esp + 014h], ebx
mov dword ptr [esp + 018h], ebx
mov dword ptr [esp + 01Ch], ebx
mov dword ptr [esp + 020h], ebx
mov byte ptr [esp + 024h], bl
mov byte ptr [esp + 025h], bl
mov dword ptr [esp + 028h], ebx
mov dword ptr [esp + 02Ch], ebx
mov dword ptr [esp + 030h], ebx
mov dword ptr [esp + 034h], ebx
mov dword ptr [esp + 038h], ebx
mov ecx, dword ptr [esp + 050h]
push ebx
push ecx
lea ecx, [esp + 010h]
mov dword ptr [esp + 04Ch], ebx
call near ptr _ZN13CEventHandler24ComputeEventResponseTaskEP6CEventP5CTask
mov eax, dword ptr [esp + 02Ch]
cmp eax, ebx
je short loc_4c429b
mov esi, eax
mov dword ptr [esp + 02Ch], ebx
loc_4c429b:
lea ecx, [esp + 8]
call near ptr sub_4c3790
mov ecx, dword ptr [esp + 014h]
cmp ecx, ebx
mov dword ptr [esp + 044h], 0FFFFFFFFh
je short loc_4c42ba
mov edx, dword ptr [ecx]
push 1
call dword ptr [edx]
loc_4c42ba:
mov ecx, dword ptr [esp + 010h]
cmp ecx, ebx
je short loc_4c42c8
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_4c42c8:
mov ecx, dword ptr [esp + 018h]
cmp ecx, ebx
je short loc_4c42d6
mov edx, dword ptr [ecx]
push 1
call dword ptr [edx]
loc_4c42d6:
mov ecx, dword ptr [esp + 03Ch]
mov eax, esi
pop esi
pop ebx
mov dword ptr fs:[0], ecx
add esp, 040h
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
