.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN23CTaskComplexPartnerDealC2EPcP4CPedhf7CVector:near
extern _ZN24CTaskComplexPartnerGreetC2EPcP4CPedhfi7CVector:near
extern _ZN5CTasknwEj:near
extern _eh_handler_4bb130:near
extern aComppartnertas:byte
public _ZN13CEventHandler32ComputeCreatePartnerTaskResponseEP6CEventP5CTaskS3_
public loc_4bb171
public loc_4bb1e3
public loc_4bb259
public loc_4bb25b
public loc_4bb25e
.text segment byte public use32 'CODE'
_ZN13CEventHandler32ComputeCreatePartnerTaskResponseEP6CEventP5CTaskS3_:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_4bb130
push eax
mov dword ptr fs:[0], esp
sub esp, 0Ch
push ebx
push esi
mov esi, dword ptr [esp + 024h]
mov eax, dword ptr [esi + 010h]
test eax, eax
mov ebx, ecx
jne short loc_4bb171
mov dword ptr [ebx + 024h], 0
mov ecx, dword ptr [esp + 014h]
mov dword ptr fs:[0], ecx
pop esi
pop ebx
add esp, 018h
ret 0Ch
loc_4bb171:
mov eax, dword ptr [esi + 0Ch]
test eax, eax
jne short loc_4bb1e3
push 074h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 024h], eax
test eax, eax
mov dword ptr [esp + 01Ch], 0
je near ptr loc_4bb259
sub esp, 0Ch
mov ecx, esp
mov dword ptr [esp + 014h], 0
mov edx, dword ptr [esp + 014h]
mov dword ptr [ecx], edx
mov dword ptr [esp + 018h], 0
mov edx, dword ptr [esp + 018h]
mov dword ptr [ecx + 4], edx
mov dword ptr [esp + 01Ch], 0
mov edx, dword ptr [esp + 01Ch]
mov dword ptr [ecx + 8], edx
mov ecx, dword ptr [esi + 018h]
xor edx, edx
mov dl, byte ptr [esi + 014h]
push ecx
mov ecx, dword ptr [esi + 010h]
push edx
push ecx
push offset aComppartnertas
mov ecx, eax
call near ptr _ZN23CTaskComplexPartnerDealC2EPcP4CPedhf7CVector
jmp short loc_4bb25b
loc_4bb1e3:
cmp eax, 1
jl short loc_4bb25e
cmp eax, 6
jg short loc_4bb25e
push 078h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 024h], eax
test eax, eax
mov dword ptr [esp + 01Ch], 1
je short loc_4bb259
sub esp, 0Ch
mov edx, esp
mov dword ptr [esp + 014h], 0
mov ecx, dword ptr [esp + 014h]
mov dword ptr [edx], ecx
mov dword ptr [esp + 018h], 0
mov ecx, dword ptr [esp + 018h]
mov dword ptr [edx + 4], ecx
mov dword ptr [esp + 01Ch], 0
mov ecx, dword ptr [esp + 01Ch]
mov dword ptr [edx + 8], ecx
mov edx, dword ptr [esi + 0Ch]
mov ecx, dword ptr [esi + 018h]
dec edx
push edx
xor edx, edx
mov dl, byte ptr [esi + 014h]
push ecx
mov ecx, dword ptr [esi + 010h]
push edx
push ecx
push offset aComppartnertas
mov ecx, eax
call near ptr _ZN24CTaskComplexPartnerGreetC2EPcP4CPedhfi7CVector
jmp short loc_4bb25b
loc_4bb259:
xor eax, eax
loc_4bb25b:
mov dword ptr [ebx + 024h], eax
loc_4bb25e:
mov ecx, dword ptr [esp + 014h]
pop esi
mov dword ptr fs:[0], ecx
pop ebx
add esp, 018h
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
