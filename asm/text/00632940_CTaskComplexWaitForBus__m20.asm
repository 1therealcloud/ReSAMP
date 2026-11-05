.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTask_86EADC__constructor:near
extern _Z13FindPlayerPedi:near
extern _ZN5CTasknwEj:near
extern _ZNK8CVehicle8IsDriverEPK4CPed:near
extern _eh_handler_632940:near
extern sub_6d1bd0:near
public CTaskComplexWaitForBus__m20
public loc_6329b4
public loc_6329c1
public loc_6329ce
public loc_6329e3
public loc_632a28
.text segment byte public use32 'CODE'
CTaskComplexWaitForBus__m20:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_632940
push eax
mov dword ptr fs:[0], esp
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
push edi
xor edi, edi
call dword ptr [eax + 010h]
cmp eax, 0EEh
je short loc_6329e3
cmp eax, 02BCh
jne near ptr loc_632a28
mov eax, dword ptr [esp + 018h]
mov ecx, dword ptr [eax + 046Ch]
mov edi, dword ptr [eax + 01Ch]
or ecx, 020000000h
or edi, 0800h
push -1
mov dword ptr [eax + 046Ch], ecx
mov dword ptr [eax + 01Ch], edi
call near ptr _Z13FindPlayerPedi
mov edi, eax
add esp, 4
test edi, edi
je short loc_6329b4
mov ecx, dword ptr [esi + 0Ch]
push edi
call near ptr sub_6d1bd0
test al, al
jne short loc_6329c1
loc_6329b4:
mov ecx, dword ptr [esi + 0Ch]
push edi
call near ptr _ZNK8CVehicle8IsDriverEPK4CPed
test al, al
je short loc_6329ce
loc_6329c1:
mov edi, dword ptr [edi + 0480h]
add dword ptr [edi + 080h], 5
loc_6329ce:
xor eax, eax
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 0Ch
ret 4
loc_6329e3:
mov eax, dword ptr [esi + 8]
mov eax, dword ptr [eax + 8]
push 050h
mov dword ptr [esi + 0Ch], eax
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_6329ce
mov ecx, dword ptr [esi + 0Ch]
push 0
push 0
push ecx
mov ecx, eax
call near ptr CTask_86EADC__constructor
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 0Ch
ret 4
loc_632a28:
mov ecx, dword ptr [esp + 8]
mov eax, edi
pop edi
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 4
db 090h,090h,090h
.text ends
end
