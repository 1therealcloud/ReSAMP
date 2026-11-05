.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN30CTaskSimpleCarSetPedInAsDriverC2EP8CVehicleP28CTaskUtilityLineUpPedWithCar:near
extern _ZN5CTasknwEj:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _eh_handler_63aee0:near
public CTask_86E720__m28
public loc_63af15
public loc_63af33
public loc_63afba
public loc_63afd3
.text segment byte public use32 'CODE'
CTask_86E720__m28:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_63aee0
push eax
mov dword ptr fs:[0], esp
push esi
mov esi, ecx
mov eax, dword ptr [esi + 0Ch]
test eax, eax
push edi
jne short loc_63af15
xor eax, eax
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 0Ch
ret 4
loc_63af15:
mov al, byte ptr [esi + 020h]
test al, al
je near ptr loc_63afd3
mov al, byte ptr [esi + 021h]
test al, al
je short loc_63af33
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 018h], eax
mov byte ptr [esi + 021h], 0
loc_63af33:
mov eax, dword ptr [esi + 018h]
mov ecx, dword ptr [esi + 01Ch]
mov edi, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add ecx, eax
cmp edi, ecx
sbb al, al
inc al
test al, al
je near ptr loc_63afd3
mov ecx, dword ptr [esi + 8]
mov edi, dword ptr [esp + 018h]
mov edx, dword ptr [ecx]
push 0
push 1
push edi
call dword ptr [edx + 018h]
test al, al
je short loc_63afd3
mov eax, dword ptr [edi + 046Ch]
test ah, 1
jne short loc_63afd3
mov eax, dword ptr [esi + 0Ch]
mov ecx, dword ptr [eax + 0460h]
test ecx, ecx
jne short loc_63afd3
push 01Ch
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_63afba
mov ecx, dword ptr [esi + 0Ch]
push 0
push ecx
mov ecx, eax
call near ptr _ZN30CTaskSimpleCarSetPedInAsDriverC2EP8CVehicleP28CTaskUtilityLineUpPedWithCar
mov byte ptr [eax + 018h], 1
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 0Ch
ret 4
loc_63afba:
xor eax, eax
mov byte ptr [eax + 018h], 1
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 0Ch
ret 4
loc_63afd3:
mov eax, dword ptr [esi + 8]
mov ecx, dword ptr [esp + 8]
pop edi
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
