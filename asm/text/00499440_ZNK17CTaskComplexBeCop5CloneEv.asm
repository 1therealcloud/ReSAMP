.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17CTaskComplexBeCopC2EihP5CTask:near
extern _ZN5CTasknwEj:near
extern _eh_handler_499440:near
public _ZNK17CTaskComplexBeCop5CloneEv
public loc_49946a
public loc_4994a6
.text segment byte public use32 'CODE'
_ZNK17CTaskComplexBeCop5CloneEv:
push -1
push offset _eh_handler_499440
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 028h]
push edi
xor edi, edi
test ecx, ecx
je short loc_49946a
mov eax, dword ptr [ecx]
call dword ptr [eax + 4]
mov edi, eax
loc_49946a:
push 050h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 8], eax
test eax, eax
mov dword ptr [esp + 014h], 0
je short loc_4994a6
movzx ecx, byte ptr [esi + 010h]
mov edx, dword ptr [esi + 0Ch]
push edi
push ecx
push edx
mov ecx, eax
call near ptr _ZN17CTaskComplexBeCopC2EihP5CTask
pop edi
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_4994a6:
mov ecx, dword ptr [esp + 0Ch]
pop edi
xor eax, eax
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
