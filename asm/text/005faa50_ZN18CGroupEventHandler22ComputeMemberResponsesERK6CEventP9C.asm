.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleC2Ev:near
extern _ZN11CTaskSimpleD2Ev:near
extern _ZN13CEventHandler24ComputeEventResponseTaskERK4CPedRK6CEvent:near
extern _ZN22CEventEditableResponse23ComputeResponseTaskTypeEP4CPedb:near
extern _ZNK4CPed7IsAliveEv:near
extern _ZTV15CTaskSimpleNone:byte
extern _eh_handler_5faa50:near
extern sub_5f7540:near
public _ZN18CGroupEventHandler22ComputeMemberResponsesERK6CEventP9CPedGroupP4CPed
public loc_5faa90
public loc_5faac0
public loc_5fab1b
public loc_5fab42
.text segment byte public use32 'CODE'
_ZN18CGroupEventHandler22ComputeMemberResponsesERK6CEventP9CPedGroupP4CPed:
push -1
push offset _eh_handler_5faa50
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 8
mov ecx, dword ptr [esp + 018h]
mov eax, dword ptr [ecx]
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 028h]
lea ebp, [esi + 030h]
call dword ptr [eax + 010h]
add esi, 0Ch
mov ebx, eax
mov dword ptr [esp + 028h], esi
mov dword ptr [esp + 024h], 8
push edi
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5faa90:
mov edi, dword ptr [esi]
test edi, edi
je near ptr loc_5fab1b
mov ecx, edi
call near ptr _ZNK4CPed7IsAliveEv
test al, al
je short loc_5fab1b
mov edx, dword ptr [ebx]
mov ecx, ebx
call dword ptr [edx + 024h]
test al, al
je short loc_5faac0
push 1
push edi
mov ecx, ebx
mov word ptr [ebx + 0Eh], 0C8h
call near ptr _ZN22CEventEditableResponse23ComputeResponseTaskTypeEP4CPedb
loc_5faac0:
push ebx
push edi
call near ptr _ZN13CEventHandler24ComputeEventResponseTaskERK4CPedRK6CEvent
mov esi, eax
add esp, 8
test esi, esi
je short loc_5fab1b
lea ecx, [esp + 010h]
call near ptr _ZN11CTaskSimpleC2Ev
mov dword ptr [esp + 010h], offset _ZTV15CTaskSimpleNone
push 0
push -1
lea eax, [ebp + 0Ch]
push eax
push esi
push edi
mov ecx, ebp
mov dword ptr [esp + 034h], 0
call near ptr sub_5f7540
lea ecx, [esp + 010h]
mov dword ptr [esp + 020h], 0FFFFFFFFh
mov dword ptr [esp + 010h], offset _ZTV15CTaskSimpleNone
call near ptr _ZN11CTaskSimpleD2Ev
mov edx, dword ptr [esi]
push 1
mov ecx, esi
call dword ptr [edx]
loc_5fab1b:
mov esi, dword ptr [esp + 02Ch]
mov eax, dword ptr [esp + 028h]
add esi, 4
dec eax
mov dword ptr [esp + 02Ch], esi
mov dword ptr [esp + 028h], eax
jne near ptr loc_5faa90
test ebx, ebx
pop edi
je short loc_5fab42
mov eax, dword ptr [ebx]
push 1
mov ecx, ebx
call dword ptr [eax]
loc_5fab42:
mov ecx, dword ptr [esp + 014h]
pop esi
pop ebp
xor eax, eax
pop ebx
mov dword ptr fs:[0], ecx
add esp, 014h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
