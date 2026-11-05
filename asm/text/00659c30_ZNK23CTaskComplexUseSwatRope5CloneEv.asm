.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexC2Ev:near
extern _ZN23CTaskComplexUseSwatRopeC2EiP5CHeli:near
extern _ZN5CTasknwEj:near
extern _ZTV23CTaskComplexUseSwatRope:byte
extern _eh_handler_659c30:near
public _ZNK23CTaskComplexUseSwatRope5CloneEv
public loc_659c88
public loc_659c9a
public loc_659cef
.text segment byte public use32 'CODE'
_ZNK23CTaskComplexUseSwatRope5CloneEv:
push -1
push offset _eh_handler_659c30
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push edi
mov edi, ecx
test byte ptr [edi + 014h], 1
je short loc_659c9a
push 01Ch
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 4], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_659c88
mov ecx, dword ptr [edi + 018h]
mov edx, dword ptr [edi + 0Ch]
push ecx
push edx
mov ecx, eax
call near ptr _ZN23CTaskComplexUseSwatRopeC2EiP5CHeli
pop edi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_659c88:
xor eax, eax
pop edi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_659c9a:
push esi
push 01Ch
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 8], esi
test esi, esi
mov dword ptr [esp + 014h], 1
je short loc_659cef
mov edi, dword ptr [edi + 0Ch]
mov ecx, esi
call near ptr _ZN12CTaskComplexC2Ev
and byte ptr [esi + 014h], 0FEh
mov dword ptr [esi + 0Ch], edi
mov dword ptr [esi], offset _ZTV23CTaskComplexUseSwatRope
mov dword ptr [esi + 010h], 0
mov dword ptr [esi + 018h], 0
mov eax, esi
pop esi
pop edi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret
loc_659cef:
mov ecx, dword ptr [esp + 0Ch]
pop esi
xor eax, eax
pop edi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
