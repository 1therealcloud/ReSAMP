.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTask_86E358__constructor:near
extern CTask_86E3A4__constructor:near
extern _ZN12CTaskManager16SetTaskSecondaryEP5CTaski:near
extern _ZN20CTaskSimpleIKManager13GetTaskAtSlotEi:near
extern _ZN5CTasknwEj:near
extern _ZNK12CTaskManager16GetTaskSecondaryEi:near
extern _eh_handler_618b60:near
extern dummy_633940:near
extern sub_618800:near
extern sub_634370:near
public sub_618b60
public loc_618bc8
public loc_618bca
public loc_618bf5
public loc_618c1f
public loc_618c2b
public loc_618c6f
public loc_618cbd
public loc_618cbf
public loc_618cd4
.text segment byte public use32 'CODE'
sub_618b60:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_618b60
push eax
mov eax, dword ptr [esp + 030h]
mov dword ptr fs:[0], esp
sub esp, 0Ch
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 030h]
push edi
push eax
push esi
call near ptr sub_618800
test al, al
je near ptr loc_618cd4
mov eax, dword ptr [esi + 047Ch]
push 5
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager16GetTaskSecondaryEi
mov edi, eax
test edi, edi
jne short loc_618bf5
push 01Ch
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 04Ch], eax
test eax, eax
mov dword ptr [esp + 024h], edi
je short loc_618bc8
mov ecx, eax
call near ptr CTask_86E358__constructor
jmp short loc_618bca
loc_618bc8:
xor eax, eax
loc_618bca:
mov ecx, dword ptr [esi + 047Ch]
push 5
push eax
add ecx, 4
mov dword ptr [esp + 02Ch], 0FFFFFFFFh
call near ptr _ZN12CTaskManager16SetTaskSecondaryEP5CTaski
mov esi, dword ptr [esi + 047Ch]
push 5
lea ecx, [esi + 4]
call near ptr _ZNK12CTaskManager16GetTaskSecondaryEi
mov edi, eax
loc_618bf5:
mov eax, dword ptr [esp + 040h]
test eax, eax
mov dword ptr [esp + 010h], 0
mov dword ptr [esp + 014h], 0
mov dword ptr [esp + 018h], 0
je short loc_618c1f
mov ebx, dword ptr [eax]
mov esi, dword ptr [eax + 4]
mov ebp, dword ptr [eax + 8]
jmp short loc_618c2b
loc_618c1f:
mov esi, dword ptr [esp + 014h]
mov ebx, dword ptr [esp + 010h]
mov ebp, dword ptr [esp + 018h]
loc_618c2b:
mov eax, dword ptr [esp + 030h]
inc eax
push eax
mov ecx, edi
mov dword ptr [esp + 050h], eax
call near ptr _ZN20CTaskSimpleIKManager13GetTaskAtSlotEi
test eax, eax
je short loc_618c6f
mov ecx, dword ptr [esp + 048h]
mov edx, dword ptr [esp + 044h]
push ecx
push edx
mov edx, dword ptr [esp + 044h]
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], ebx
mov dword ptr [ecx + 4], esi
mov dword ptr [ecx + 8], ebp
mov ecx, dword ptr [esp + 04Ch]
push edx
mov edx, dword ptr [esp + 044h]
push ecx
push edx
mov ecx, eax
call near ptr sub_634370
jmp short loc_618cd4
loc_618c6f:
push 05Ch
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 034h], eax
test eax, eax
mov dword ptr [esp + 024h], 1
je short loc_618cbd
mov ecx, dword ptr [esp + 048h]
mov edx, dword ptr [esp + 044h]
push ecx
push edx
mov edx, dword ptr [esp + 044h]
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], ebx
mov dword ptr [ecx + 4], esi
mov dword ptr [ecx + 8], ebp
mov ecx, dword ptr [esp + 04Ch]
push edx
mov edx, dword ptr [esp + 048h]
push ecx
mov ecx, dword ptr [esp + 048h]
push edx
push ecx
mov ecx, eax
call near ptr CTask_86E3A4__constructor
jmp short loc_618cbf
loc_618cbd:
xor eax, eax
loc_618cbf:
mov edx, dword ptr [esp + 04Ch]
push edx
push eax
mov ecx, edi
mov dword ptr [esp + 02Ch], 0FFFFFFFFh
call near ptr dummy_633940
loc_618cd4:
mov ecx, dword ptr [esp + 01Ch]
pop edi
pop esi
pop ebp
mov dword ptr fs:[0], ecx
pop ebx
add esp, 018h
ret 024h
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
