.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CColSphere3SetEfRK7CVectorhhh:near
extern _ZN20CTaskSimpleGoToPointC2EiRK7CVectorfbb:near
extern _ZN5CTasknwEj:near
extern _eh_handler_6584e0:near
extern sub_5f1890:near
extern unk_86fc78:byte
public CTaskComplexWalkRoundFire__m24
public loc_65850d
public loc_658510
public loc_6585a2
.text segment byte public use32 'CODE'
CTaskComplexWalkRoundFire__m24:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_6584e0
push eax
mov dword ptr fs:[0], esp
sub esp, 02Ch
push ebx
mov ebx, dword ptr [esp + 040h]
mov eax, dword ptr [ebx + 014h]
test eax, eax
push esi
push edi
mov esi, ecx
je short loc_65850d
add eax, 030h
jmp short loc_658510
loc_65850d:
lea eax, [ebx + 4]
loc_658510:
mov edx, dword ptr [eax]
lea edi, [esi + 02Ch]
mov ecx, edi
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov dword ptr [ecx + 4], edx
mov eax, dword ptr [eax + 8]
mov edx, dword ptr [esi + 01Ch]
push 0FFh
push 0
mov dword ptr [ecx + 8], eax
push 0
lea ecx, [esi + 010h]
push ecx
push edx
lea ecx, [esp + 038h]
call near ptr _ZN10CColSphere3SetEfRK7CVectorhhh
lea eax, [esp + 0Ch]
push eax
lea ecx, [esp + 01Ch]
push ecx
lea edx, [esi + 020h]
push edx
push edi
lea eax, [esp + 034h]
push eax
push ebx
call near ptr sub_5f1890
push 030h
call near ptr _ZN5CTasknwEj
add esp, 01Ch
mov dword ptr [esp + 048h], eax
test eax, eax
mov dword ptr [esp + 040h], 0
je short loc_6585a2
mov ecx, dword ptr ds:[unk_86fc78]
push 0
push 0
push ecx
mov ecx, dword ptr [esi + 0Ch]
lea edx, [esp + 018h]
push edx
push ecx
mov ecx, eax
call near ptr _ZN20CTaskSimpleGoToPointC2EiRK7CVectorfbb
pop edi
pop esi
pop ebx
mov ecx, dword ptr [esp + 02Ch]
mov dword ptr fs:[0], ecx
add esp, 038h
ret 4
loc_6585a2:
mov ecx, dword ptr [esp + 038h]
pop edi
pop esi
xor eax, eax
pop ebx
mov dword ptr fs:[0], ecx
add esp, 038h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
