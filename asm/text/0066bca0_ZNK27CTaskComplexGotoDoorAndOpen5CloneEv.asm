.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN27CTaskComplexGotoDoorAndOpenC2EP7CObject:near
extern _ZN27CTaskComplexGotoDoorAndOpenC2ERK7CVectorS2_:near
extern _ZN5CTasknwEj:near
extern _eh_handler_66bca0:near
public _ZNK27CTaskComplexGotoDoorAndOpen5CloneEv
public loc_66bcf4
public loc_66bd2b
.text segment byte public use32 'CODE'
_ZNK27CTaskComplexGotoDoorAndOpen5CloneEv:
push -1
push offset _eh_handler_66bca0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
test byte ptr [esi + 034h], 1
push 038h
je short loc_66bcf4
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 4], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_66bd2b
mov ecx, dword ptr [esi + 0Ch]
push ecx
mov ecx, eax
call near ptr _ZN27CTaskComplexGotoDoorAndOpenC2EP7CObject
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_66bcf4:
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 4], eax
test eax, eax
mov dword ptr [esp + 010h], 1
je short loc_66bd2b
lea edx, [esi + 01Ch]
push edx
add esi, 010h
push esi
mov ecx, eax
call near ptr _ZN27CTaskComplexGotoDoorAndOpenC2ERK7CVectorS2_
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_66bd2b:
mov ecx, dword ptr [esp + 8]
xor eax, eax
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h
.text ends
end
