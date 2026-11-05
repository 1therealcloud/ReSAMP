.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0_7CTaskSimpleOnEscalator@@6B@:byte
extern _ZN21CTaskSimpleStandStillC2Eibbf:near
extern _ZN5CTasknwEj:near
extern _eh_handler_4bc150:near
public dummy_4BC150
public loc_4bc1b0
.text segment byte public use32 'CODE'
dummy_4BC150:
push -1
push offset _eh_handler_4bc150
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push edi
push 020h
mov edi, ecx
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 8], esi
xor eax, eax
cmp esi, eax
mov dword ptr [esp + 014h], eax
je short loc_4bc1b0
push 041000000h
push eax
push 1
push eax
mov ecx, esi
call near ptr _ZN21CTaskSimpleStandStillC2Eibbf
mov dword ptr [esi], offset ??0_7CTaskSimpleOnEscalator@@6B@
mov dword ptr [edi + 024h], esi
pop edi
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret 0Ch
loc_4bc1b0:
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr [edi + 024h], eax
pop edi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
