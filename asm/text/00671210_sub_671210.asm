.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN27CTaskComplexGotoDoorAndOpenC2EP7CObject:near
extern _ZN5CTasknwEj:near
extern _eh_handler_671210:near
extern sub_43f630:near
extern sub_66c350:near
public _sub_671210
public loc_671244
public loc_671247
public loc_671290
public loc_671297
public loc_67129c
public loc_6712a3
.text segment byte public use32 'CODE'
_sub_671210:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_671210
push eax
mov dword ptr fs:[0], esp
push esi
mov esi, ecx
mov al, byte ptr [esi + 014h]
test al, 1
push edi
jne short loc_671297
or al, 1
mov byte ptr [esi + 014h], al
mov eax, dword ptr [esi + 0Ch]
mov ecx, dword ptr [eax + 038h]
test ecx, ecx
je short loc_671244
mov dword ptr [esi + 010h], ecx
jmp short loc_671247
loc_671244:
mov dword ptr [esi + 010h], eax
loc_671247:
push 041200000h
push eax
call near ptr sub_43f630
mov edi, eax
add esp, 8
test edi, edi
je short loc_671290
push 038h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_6712a3
push edi
mov ecx, eax
call near ptr _ZN27CTaskComplexGotoDoorAndOpenC2EP7CObject
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 0Ch
ret 4
loc_671290:
mov eax, dword ptr [esp + 018h]
push eax
jmp short loc_67129c
loc_671297:
mov ecx, dword ptr [esp + 018h]
push ecx
loc_67129c:
mov ecx, esi
call near ptr sub_66c350
loc_6712a3:
mov ecx, dword ptr [esp + 8]
pop edi
xor eax, eax
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
