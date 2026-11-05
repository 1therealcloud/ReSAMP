.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??_7CTaskSimpleSay@@6B@:byte
extern CPed__RestartNonPartialAnims:near
extern CTaskComplexGetUpAndStandStill__ctor:near
extern _ZN11CTaskSimpleC2Ev:near
extern _ZN12CTaskManager7SetTaskEP5CTaskib:near
extern _ZN5CTasknwEj:near
extern _eh_handler_4b97b0:near
extern sub_673d00:near
public sub_4b97b0
public loc_4b983b
public loc_4b983d
public loc_4b988d
public loc_4b988f
public loc_4b98c1
.text segment byte public use32 'CODE'
sub_4b97b0:
push -1
push offset _eh_handler_4b97b0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push ebx
push esi
mov esi, ecx
mov eax, dword ptr [esi]
mov dword ptr [eax + 0540h], 042C80000h
mov eax, dword ptr [esi]
or dword ptr [eax + 01Ch], 1
mov eax, dword ptr [esi]
push edi
and dword ptr [eax + 0470h], 0FFFFFFEFh
mov eax, dword ptr [esi]
and dword ptr [eax + 0470h], 07FFFFFFFh
mov eax, dword ptr [esi]
and dword ptr [eax + 0474h], 0FFFFFEFFh
mov ecx, dword ptr [esi]
mov dword ptr [ecx + 0530h], 1
mov eax, dword ptr [esi]
and dword ptr [eax + 040h], 0DFFFFFFFh
mov ecx, dword ptr [esi]
call near ptr CPed__RestartNonPartialAnims
push 0Ch
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 0Ch], eax
xor ebx, ebx
cmp eax, ebx
mov dword ptr [esp + 018h], ebx
je short loc_4b983b
mov ecx, eax
call near ptr CTaskComplexGetUpAndStandStill__ctor
jmp short loc_4b983d
loc_4b983b:
xor eax, eax
loc_4b983d:
push 01Ch
mov dword ptr [esp + 01Ch], 0FFFFFFFFh
mov dword ptr [esi + 024h], eax
call near ptr _ZN5CTasknwEj
mov edi, eax
add esp, 4
mov dword ptr [esp + 0Ch], edi
cmp edi, ebx
mov dword ptr [esp + 018h], 1
je short loc_4b988d
mov ecx, edi
call near ptr _ZN11CTaskSimpleC2Ev
mov dword ptr [edi], offset ??_7CTaskSimpleSay@@6B@
mov dword ptr [edi + 8], 0B3h
mov dword ptr [edi + 0Ch], 0FFFFFFFFh
mov dword ptr [edi + 010h], ebx
mov dword ptr [edi + 014h], ebx
mov byte ptr [edi + 018h], bl
mov byte ptr [edi + 019h], bl
jmp short loc_4b988f
loc_4b988d:
xor edi, edi
loc_4b988f:
mov dword ptr [esi + 02Ch], edi
mov esi, dword ptr [esi]
mov edi, dword ptr [esi + 047Ch]
cmp dword ptr [edi + 010h], ebx
mov dword ptr [esp + 018h], 0FFFFFFFFh
jne short loc_4b98c1
cmp dword ptr [edi + 014h], ebx
jne short loc_4b98c1
push esi
call near ptr sub_673d00
add esp, 4
push ebx
push 4
push eax
lea ecx, [edi + 4]
call near ptr _ZN12CTaskManager7SetTaskEP5CTaskib
loc_4b98c1:
mov ecx, dword ptr [esp + 010h]
pop edi
pop esi
pop ebx
mov dword ptr fs:[0], ecx
add esp, 010h
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
