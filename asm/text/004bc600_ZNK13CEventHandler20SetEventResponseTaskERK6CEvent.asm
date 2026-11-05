.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskManager16SetTaskSecondaryEP5CTaski:near
extern _ZN13CEventHandler16IsTemporaryEventERK6CEvent:near
extern _ZN18CTaskComplexFacial10SetRequestEiiii:near
extern _ZNK12CTaskManager16GetTaskSecondaryEi:near
extern dummy_600DC0:near
extern dummy_600DE0:near
extern dummy_600E00:near
public _ZNK13CEventHandler20SetEventResponseTaskERK6CEvent
public loc_4bc61e
public loc_4bc645
public loc_4bc65b
public loc_4bc68a
public loc_4bc698
public loc_4bc6aa
public loc_4bc6bc
public loc_4bc70a
.text segment byte public use32 'CODE'
_ZNK13CEventHandler20SetEventResponseTaskERK6CEvent:
push ebx
push ebp
push esi
mov esi, ecx
mov eax, dword ptr [esi]
mov ebx, dword ptr [eax + 047Ch]
mov eax, dword ptr [esi + 020h]
test eax, eax
je short loc_4bc61e
push 1
push eax
mov ecx, ebx
call near ptr dummy_600DC0
loc_4bc61e:
mov eax, dword ptr [esi + 024h]
test eax, eax
mov ebp, dword ptr [esp + 010h]
je short loc_4bc65b
push ebp
call near ptr _ZN13CEventHandler16IsTemporaryEventERK6CEvent
add esp, 4
test al, al
push 0
je short loc_4bc645
mov ecx, dword ptr [esi + 024h]
push ecx
mov ecx, ebx
call near ptr dummy_600DE0
jmp short loc_4bc65b
loc_4bc645:
push 0
mov ecx, ebx
call near ptr dummy_600DE0
mov edx, dword ptr [esi + 024h]
push 0
push edx
mov ecx, ebx
call near ptr dummy_600E00
loc_4bc65b:
mov eax, dword ptr [esi + 028h]
test eax, eax
je short loc_4bc698
push edi
lea edi, [ebx + 4]
push 0
mov ecx, edi
call near ptr _ZNK12CTaskManager16GetTaskSecondaryEi
test eax, eax
je short loc_4bc68a
push 0
mov ecx, edi
call near ptr _ZNK12CTaskManager16GetTaskSecondaryEi
mov ecx, dword ptr [esi]
mov edx, dword ptr [eax]
push 0
push 1
push ecx
mov ecx, eax
call dword ptr [edx + 018h]
loc_4bc68a:
mov edx, dword ptr [esi + 028h]
push 0
push edx
mov ecx, edi
call near ptr _ZN12CTaskManager16SetTaskSecondaryEP5CTaski
pop edi
loc_4bc698:
mov eax, dword ptr [esi + 02Ch]
test eax, eax
je short loc_4bc6aa
push 2
push eax
lea ecx, [ebx + 4]
call near ptr _ZN12CTaskManager16SetTaskSecondaryEP5CTaski
loc_4bc6aa:
mov eax, dword ptr [esi + 030h]
test eax, eax
je short loc_4bc6bc
push 4
push eax
lea ecx, [ebx + 4]
call near ptr _ZN12CTaskManager16SetTaskSecondaryEP5CTaski
loc_4bc6bc:
mov eax, dword ptr [ebp]
mov ecx, ebp
call dword ptr [eax + 024h]
test al, al
je short loc_4bc70a
mov ecx, dword ptr [esi]
mov eax, dword ptr [ecx + 047Ch]
push 3
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager16GetTaskSecondaryEi
test eax, eax
je short loc_4bc70a
movsx ecx, word ptr [ebp + 010h]
cmp ecx, -1
je short loc_4bc70a
mov edx, dword ptr [esi]
mov eax, dword ptr [edx + 047Ch]
push 0
push -1
push 02710h
push ecx
push 3
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager16GetTaskSecondaryEi
mov ecx, eax
call near ptr _ZN18CTaskComplexFacial10SetRequestEiiii
loc_4bc70a:
pop esi
pop ebp
pop ebx
ret 4
.text ends
end
