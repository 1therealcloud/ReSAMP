.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _CTaskAllocator_870EA8__constructor:near
extern _TaskAllocatorPool__allocate:near
extern _eh_handler_5f7a00:near
public sub_5f7a00
public loc_5f7a4b
.text segment byte public use32 'CODE'
sub_5f7a00:
push -1
push offset _eh_handler_5f7a00
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push 014h
call near ptr _TaskAllocatorPool__allocate
add esp, 4
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
test eax, eax
mov dword ptr [esp + 0Ch], 0
je short loc_5f7a4b
mov ecx, dword ptr [esp + 018h]
push ecx
mov ecx, eax
call near ptr _CTaskAllocator_870EA8__constructor
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_5f7a4b:
mov ecx, dword ptr [esp + 4]
xor eax, eax
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h
.text ends
end
