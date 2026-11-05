.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTask_85A388__constructor:near
extern _ZN5CTasknwEj:near
extern _eh_handler_495fb0:near
public CTask_85A388__clone
public loc_496012
public loc_496014
.text segment byte public use32 'CODE'
CTask_85A388__clone:
push -1
push offset _eh_handler_495fb0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push 054h
mov esi, ecx
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 4], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_496012
mov edx, dword ptr [esi + 024h]
xor ecx, ecx
mov cl, byte ptr [esi + 050h]
push 1
and ecx, 0FFFFFF01h
push ecx
mov ecx, dword ptr [esi + 01Ch]
push edx
mov edx, dword ptr [esi + 018h]
push ecx
mov ecx, dword ptr [esi + 014h]
push edx
mov edx, dword ptr [esi + 010h]
push ecx
mov ecx, dword ptr [esi + 0Ch]
push edx
push ecx
mov ecx, eax
call near ptr CTask_85A388__constructor
jmp short loc_496014
loc_496012:
xor eax, eax
loc_496014:
mov edx, dword ptr [esi + 044h]
mov dword ptr [eax + 044h], edx
mov ecx, dword ptr [esi + 048h]
mov dword ptr [eax + 048h], ecx
mov edx, dword ptr [esi + 04Ch]
mov dword ptr [eax + 04Ch], edx
mov cl, byte ptr [esi + 050h]
mov dl, byte ptr [eax + 050h]
xor cl, dl
and cl, 8
xor dl, cl
mov ecx, dword ptr [esp + 8]
mov byte ptr [eax + 050h], dl
fld dword ptr [esi + 020h]
fstp dword ptr [eax + 020h]
mov edx, dword ptr [esi + 04Ch]
mov dword ptr [eax + 04Ch], edx
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
