.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CPointRoutenwEj:near
extern _ZN12CTaskComplexC2Ev:near
extern __vT__CTaskComplexDrivePointRoute:byte
extern _eh_handler_6433e0:near
extern sub_63a040:near
public CTaskComplexDrivePointRoute__ctor
public loc_643436
public loc_643438
.text segment byte public use32 'CODE'
CTaskComplexDrivePointRoute__ctor:
push -1
push offset _eh_handler_6433e0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
push edi
mov dword ptr [esp + 8], esi
call near ptr _ZN12CTaskComplexC2Ev
mov eax, dword ptr [esp + 01Ch]
push 064h
mov dword ptr [esp + 018h], 0
mov dword ptr [esi], offset __vT__CTaskComplexDrivePointRoute
mov dword ptr [esi + 0Ch], eax
call near ptr _ZN11CPointRoutenwEj
mov edi, eax
add esp, 4
test edi, edi
je short loc_643436
mov ecx, dword ptr [esp + 020h]
push ecx
mov ecx, edi
call near ptr sub_63a040
jmp short loc_643438
loc_643436:
xor edi, edi
loc_643438:
mov eax, dword ptr [esp + 028h]
mov edx, dword ptr [esp + 024h]
mov ecx, dword ptr [esp + 02Ch]
mov dword ptr [esi + 018h], eax
mov eax, dword ptr [esp + 034h]
mov dword ptr [esi + 014h], edx
mov edx, dword ptr [esp + 030h]
mov dword ptr [esi + 010h], edi
mov dword ptr [esi + 01Ch], ecx
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr [esi + 024h], eax
mov dword ptr [esi + 020h], edx
mov dword ptr [esi + 028h], 0
pop edi
mov eax, esi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 01Ch
db 090h,090h,090h,090h,090h,090h
.text ends
end
