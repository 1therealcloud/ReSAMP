.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CEventGroup__removeActorEvent:near
extern _ZN13CEventHandler24ComputeEventResponseTaskEP6CEventP5CTask:near
extern _ZNK12CTaskManager13GetActiveTaskEv:near
extern _ZNK13CEventHandler20SetEventResponseTaskERK6CEvent:near
extern dummy_4BC550:near
extern sub_4ab6d0:near
extern sub_4ab700:near
extern sub_4ab760:near
extern sub_4ab7c0:near
extern sub_4bc4b0:near
extern sub_4bc580:near
extern sub_6819a0:near
public _ZN13CEventHandler12HandleEventsEv
public loc_4c3f34
public loc_4c3f67
public loc_4c3f7d
public loc_4c3fa6
public loc_4c3fb2
public loc_4c3fc8
public loc_4c3fd5
public loc_4c3fdc
public loc_4c3ff1
public loc_4c3ff8
public loc_4c4015
public loc_4c4027
public loc_4c4031
public loc_4c404a
public loc_4c409d
public loc_4c40b8
public loc_4c40cc
public loc_4c40d3
public loc_4c40db
public loc_4c4115
public loc_4c4123
public loc_4c413f
public loc_4c415b
public loc_4c4172
public loc_4c4193
public loc_4c41a7
public loc_4c41d0
public loc_4c41e4
public loc_4c41ff
.text segment byte public use32 'CODE'
_ZN13CEventHandler12HandleEventsEv:
sub esp, 01Ch
push ebx
push ebp
push esi
mov ebx, ecx
mov eax, dword ptr [ebx + 010h]
test eax, eax
lea esi, [ebx + 4]
push edi
je short loc_4c3f34
mov ecx, dword ptr [esi + 8]
test ecx, ecx
jne short loc_4c3f34
mov dword ptr [esi + 4], eax
mov dword ptr [esi + 0Ch], 0
loc_4c3f34:
mov eax, dword ptr [ebx]
mov eax, dword ptr [eax + 047Ch]
mov ebp, dword ptr [esi]
lea ecx, [eax + 4]
mov dword ptr [esp + 020h], ecx
mov ecx, dword ptr [ecx]
mov edx, ecx
test edx, edx
mov dword ptr [esp + 024h], ebp
mov dword ptr [esp + 014h], edx
jne short loc_4c3f67
mov edx, dword ptr [eax + 8]
test edx, edx
mov dword ptr [esp + 014h], edx
jne short loc_4c3f67
mov edx, dword ptr [eax + 0Ch]
mov dword ptr [esp + 014h], edx
loc_4c3f67:
test ecx, ecx
mov edx, dword ptr [eax + 8]
mov dword ptr [esp + 028h], edx
mov dword ptr [esp + 01Ch], ecx
jne short loc_4c3f7d
mov ecx, dword ptr [eax + 0Ch]
mov dword ptr [esp + 01Ch], ecx
loc_4c3f7d:
add eax, 068h
mov ecx, eax
mov dword ptr [esp + 018h], eax
call near ptr sub_4ab7c0
mov ecx, dword ptr [esp + 018h]
mov edi, eax
call near ptr sub_4ab6d0
test ebp, ebp
je short loc_4c3fb2
mov eax, dword ptr [esp + 014h]
test eax, eax
jne short loc_4c3fa6
mov dword ptr [esi], eax
jmp short loc_4c3fb2
loc_4c3fa6:
xor edx, edx
cmp ebp, eax
setne dl
dec edx
and edx, eax
mov dword ptr [esi], edx
loc_4c3fb2:
mov eax, dword ptr [esp + 028h]
test eax, eax
jne short loc_4c3fdc
mov eax, dword ptr [esp + 01Ch]
test eax, eax
jne short loc_4c3fc8
mov dword ptr [esi], 0
loc_4c3fc8:
mov ecx, dword ptr [esi + 8]
test ecx, ecx
je short loc_4c3fd5
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_4c3fd5:
mov dword ptr [esi + 8], 0
loc_4c3fdc:
mov eax, dword ptr [esp + 01Ch]
test eax, eax
jne short loc_4c3ff8
mov ecx, dword ptr [esi + 4]
test ecx, ecx
je short loc_4c3ff1
mov edx, dword ptr [ecx]
push 1
call dword ptr [edx]
loc_4c3ff1:
mov dword ptr [esi + 4], 0
loc_4c3ff8:
test edi, edi
je near ptr loc_4c409d
mov eax, dword ptr [edi]
mov ecx, edi
call dword ptr [eax + 4]
cmp eax, 9
jne short loc_4c4015
mov ecx, dword ptr [ebx]
mov edx, dword ptr [ecx]
push 0
call dword ptr [edx + 010h]
loc_4c4015:
mov eax, dword ptr [esi + 8]
test eax, eax
jne short loc_4c4027
mov eax, dword ptr [esi + 4]
test eax, eax
je near ptr loc_4c40db
loc_4c4027:
mov eax, dword ptr [esi + 8]
test eax, eax
jne short loc_4c4031
mov eax, dword ptr [esi + 4]
loc_4c4031:
mov edx, dword ptr [eax]
mov ecx, eax
call dword ptr [edx + 03Ch]
test al, al
jne near ptr loc_4c40db
mov ebp, dword ptr [esi + 8]
test ebp, ebp
jne short loc_4c404a
mov ebp, dword ptr [esi + 4]
loc_4c404a:
mov eax, dword ptr [edi]
mov ecx, edi
call dword ptr [eax + 4]
mov edx, dword ptr [ebp]
mov ecx, ebp
mov dword ptr [esp + 028h], eax
call dword ptr [edx + 4]
mov ecx, dword ptr [esp + 028h]
cmp eax, ecx
jne short loc_4c40db
push edi
mov edi, dword ptr [esp + 01Ch]
mov ecx, edi
call near ptr CEventGroup__removeActorEvent
push 0
mov ecx, edi
call near ptr sub_4ab760
mov ecx, edi
call near ptr sub_4ab700
mov eax, dword ptr [esp + 014h]
test eax, eax
jne short loc_4c40d3
pop edi
mov dword ptr [esi], 0
mov ecx, esi
pop esi
pop ebp
pop ebx
add esp, 01Ch
jmp near ptr dummy_4BC550
loc_4c409d:
mov eax, dword ptr [esp + 014h]
test eax, eax
jne short loc_4c40d3
mov dword ptr [esi], 0
mov ecx, dword ptr [esi + 8]
test ecx, ecx
je short loc_4c40b8
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_4c40b8:
mov ecx, dword ptr [esi + 4]
test ecx, ecx
mov dword ptr [esi + 8], 0
je short loc_4c40cc
mov edx, dword ptr [ecx]
push 1
call dword ptr [edx]
loc_4c40cc:
mov dword ptr [esi + 4], 0
loc_4c40d3:
pop edi
pop esi
pop ebp
pop ebx
add esp, 01Ch
ret
loc_4c40db:
push edi
mov ecx, esi
call near ptr sub_4bc580
test al, al
je near ptr loc_4c41ff
mov ecx, dword ptr [esp + 020h]
mov byte ptr [esp + 013h], 1
call near ptr _ZNK12CTaskManager13GetActiveTaskEv
mov ebp, eax
test ebp, ebp
je short loc_4c4115
mov ecx, dword ptr [ebx]
mov eax, dword ptr [ebp]
push edi
push 1
push ecx
mov ecx, ebp
call dword ptr [eax + 018h]
test al, al
jne short loc_4c4115
xor cl, cl
jmp short loc_4c4123
loc_4c4115:
mov ecx, dword ptr [esp + 020h]
push edi
call near ptr sub_6819a0
mov cl, byte ptr [esp + 013h]
loc_4c4123:
mov eax, dword ptr [esp + 014h]
test eax, eax
jne short loc_4c41a7
mov eax, dword ptr [esp + 024h]
test eax, eax
jne short loc_4c4172
test cl, cl
jne short loc_4c413f
dec dword ptr [edi + 4]
jmp near ptr loc_4c41ff
loc_4c413f:
push 0
push edi
mov ecx, ebx
call near ptr _ZN13CEventHandler24ComputeEventResponseTaskEP6CEventP5CTask
mov eax, dword ptr [ebx + 024h]
test eax, eax
je short loc_4c415b
mov edx, dword ptr [ebx]
push edi
push edx
mov ecx, esi
call near ptr sub_4bc4b0
loc_4c415b:
push edi
mov ecx, ebx
call near ptr _ZNK13CEventHandler20SetEventResponseTaskERK6CEvent
mov ecx, dword ptr [esp + 018h]
push edi
call near ptr CEventGroup__removeActorEvent
jmp near ptr loc_4c41ff
loc_4c4172:
push eax
push edi
mov ecx, ebx
call near ptr _ZN13CEventHandler24ComputeEventResponseTaskEP6CEventP5CTask
mov eax, dword ptr [ebx + 024h]
test eax, eax
mov dword ptr [esi], 0
je short loc_4c4193
mov eax, dword ptr [ebx]
push edi
push eax
mov ecx, esi
call near ptr sub_4bc4b0
loc_4c4193:
push edi
mov ecx, ebx
call near ptr _ZNK13CEventHandler20SetEventResponseTaskERK6CEvent
mov ecx, dword ptr [esp + 018h]
push edi
call near ptr CEventGroup__removeActorEvent
jmp short loc_4c41ff
loc_4c41a7:
test cl, cl
je short loc_4c41e4
mov ecx, dword ptr [esp + 024h]
push ecx
push edi
mov ecx, ebx
call near ptr _ZN13CEventHandler24ComputeEventResponseTaskEP6CEventP5CTask
mov eax, dword ptr [ebx + 024h]
test eax, eax
mov dword ptr [esi], 0
je short loc_4c41d0
mov edx, dword ptr [ebx]
push edi
push edx
mov ecx, esi
call near ptr sub_4bc4b0
loc_4c41d0:
push edi
mov ecx, ebx
call near ptr _ZNK13CEventHandler20SetEventResponseTaskERK6CEvent
mov ecx, dword ptr [esp + 018h]
push edi
call near ptr CEventGroup__removeActorEvent
jmp short loc_4c41ff
loc_4c41e4:
mov edx, dword ptr [edi + 4]
dec edx
push edi
mov dword ptr [edi + 4], edx
mov ecx, dword ptr [ebx]
mov eax, dword ptr [ebp]
push 0
push ecx
mov ecx, ebp
call dword ptr [eax + 018h]
mov edx, dword ptr [esp + 014h]
mov dword ptr [esi], edx
loc_4c41ff:
mov esi, dword ptr [esp + 018h]
push 0
mov ecx, esi
call near ptr sub_4ab760
pop edi
mov ecx, esi
pop esi
pop ebp
pop ebx
add esp, 01Ch
jmp near ptr sub_4ab700
db 090h,090h,090h,090h,090h,090h
.text ends
end
