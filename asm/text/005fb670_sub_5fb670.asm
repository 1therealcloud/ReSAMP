.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleC2Ev:near
extern _ZN11CTaskSimpleD2Ev:near
extern _ZN25CTaskComplexKillPedOnFootC2EP4CPedijjji:near
extern _ZN25CTaskComplexKillPedOnFootD2Ev:near
extern _ZTV15CTaskSimpleNone:byte
extern _eh_handler_5fb670:near
extern sub_5f7540:near
extern sub_5f7a60:near
extern sub_5fa130:near
public sub_5fb670
public loc_5fb6cf
public loc_5fb6e1
public loc_5fb755
public loc_5fb76f
.text segment byte public use32 'CODE'
sub_5fb670:
push ebp
mov ebp, esp
and esp, 0FFFFFFF8h
push -1
push offset _eh_handler_5fb670
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 050h
push ebx
mov ebx, dword ptr [ebp + 0Ch]
test ebx, ebx
push esi
push edi
je near ptr loc_5fb76f
mov esi, dword ptr [ebp + 8]
push ebx
push esi
call near ptr sub_5f7a60
add esp, 8
test al, al
jne short loc_5fb6cf
mov eax, dword ptr [ebp + 010h]
push 0
push eax
push ebx
push esi
call near ptr sub_5fa130
add esp, 010h
mov ecx, dword ptr [esp + 05Ch]
mov dword ptr fs:[0], ecx
pop edi
pop esi
pop ebx
mov esp, ebp
pop ebp
ret
loc_5fb6cf:
lea edi, [esi + 030h]
add esi, 0Ch
mov dword ptr [esp + 010h], esi
mov dword ptr [esp + 014h], 8
loc_5fb6e1:
mov esi, dword ptr [esi]
test esi, esi
je short loc_5fb755
push 1
push 0
push 0
push 0
push -1
push ebx
lea ecx, [esp + 038h]
call near ptr _ZN25CTaskComplexKillPedOnFootC2EP4CPedijjji
lea ecx, [esp + 018h]
mov dword ptr [esp + 064h], 0
call near ptr _ZN11CTaskSimpleC2Ev
mov dword ptr [esp + 018h], offset _ZTV15CTaskSimpleNone
push 0
push -1
lea ecx, [edi + 0Ch]
push ecx
lea edx, [esp + 02Ch]
push edx
push esi
mov ecx, edi
mov byte ptr [esp + 078h], 1
call near ptr sub_5f7540
lea ecx, [esp + 018h]
mov byte ptr [esp + 064h], 0
mov dword ptr [esp + 018h], offset _ZTV15CTaskSimpleNone
call near ptr _ZN11CTaskSimpleD2Ev
lea ecx, [esp + 020h]
mov dword ptr [esp + 064h], 0FFFFFFFFh
call near ptr _ZN25CTaskComplexKillPedOnFootD2Ev
loc_5fb755:
mov esi, dword ptr [esp + 010h]
mov eax, dword ptr [esp + 014h]
add esi, 4
dec eax
mov dword ptr [esp + 010h], esi
mov dword ptr [esp + 014h], eax
jne near ptr loc_5fb6e1
loc_5fb76f:
mov ecx, dword ptr [esp + 05Ch]
pop edi
pop esi
xor eax, eax
mov dword ptr fs:[0], ecx
pop ebx
mov esp, ebp
pop ebp
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
