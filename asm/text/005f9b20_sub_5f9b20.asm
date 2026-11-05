.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTask_86FAC8__constructor:near
extern CTask_86FAC8__destructor:near
extern _ZN11CTaskSimpleC2Ev:near
extern _ZN11CTaskSimpleD2Ev:near
extern _ZTV15CTaskSimpleNone:byte
extern _eh_handler_5f9b20:near
extern sub_5f7540:near
public sub_5f9b20
public loc_5f9bb7
.text segment byte public use32 'CODE'
sub_5f9b20:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_5f9b20
push eax
mov eax, dword ptr [esp + 014h]
mov dword ptr fs:[0], esp
sub esp, 02Ch
push esi
push edi
mov edi, dword ptr [eax + 028h]
test edi, edi
lea esi, [eax + 030h]
je short loc_5f9bb7
mov eax, dword ptr [esp + 044h]
mov ecx, dword ptr [eax + 010h]
mov edx, dword ptr [eax + 0Ch]
push ecx
push edx
lea ecx, [esp + 018h]
call near ptr CTask_86FAC8__constructor
lea ecx, [esp + 8]
mov dword ptr [esp + 03Ch], 0
call near ptr _ZN11CTaskSimpleC2Ev
mov dword ptr [esp + 8], offset _ZTV15CTaskSimpleNone
push 0
push -1
lea eax, [esi + 0Ch]
push eax
lea ecx, [esp + 01Ch]
push ecx
push edi
mov ecx, esi
mov byte ptr [esp + 050h], 1
call near ptr sub_5f7540
lea ecx, [esp + 8]
mov byte ptr [esp + 03Ch], 0
mov dword ptr [esp + 8], offset _ZTV15CTaskSimpleNone
call near ptr _ZN11CTaskSimpleD2Ev
lea ecx, [esp + 010h]
mov dword ptr [esp + 03Ch], 0FFFFFFFFh
call near ptr CTask_86FAC8__destructor
loc_5f9bb7:
mov ecx, dword ptr [esp + 034h]
pop edi
xor eax, eax
pop esi
mov dword ptr fs:[0], ecx
add esp, 038h
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
