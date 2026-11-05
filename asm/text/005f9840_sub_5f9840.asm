.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??_7CTaskComplexLeaveAnyCar@@6B@:byte
extern CTask_86FB5C__constructor:near
extern _Z13FindPlayerPedi:near
extern _ZN11CTaskSimpleC2Ev:near
extern _ZN11CTaskSimpleD2Ev:near
extern _ZN12CTaskComplexC2Ev:near
extern _ZN20CTaskComplexSequence7AddTaskEP5CTask:near
extern _ZN20CTaskComplexSequenceC2Ev:near
extern _ZN20CTaskComplexSequenceD2Ev:near
extern _ZN20CTaskSimpleGoToPointC2EiRK7CVectorfbb:near
extern _ZN5CTasknwEj:near
extern _ZTV15CTaskSimpleNone:byte
extern _eh_handler_5f9840:near
extern sub_5f7540:near
public sub_5f9840
public loc_5f9880
public loc_5f9896
public loc_5f98d6
public loc_5f98d8
public loc_5f9908
public loc_5f990a
public loc_5f9956
public loc_5f9959
public loc_5f996d
public loc_5f996f
public loc_5f997d
public loc_5f99cd
public loc_5f99cf
.text segment byte public use32 'CODE'
sub_5f9840:
push -1
push offset _eh_handler_5f9840
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 048h
mov eax, dword ptr [esp + 058h]
push ebx
push ebp
mov ebp, dword ptr [eax + 0Ch]
push edi
mov edi, dword ptr [esp + 068h]
xor ebx, ebx
lea ecx, [edi + 030h]
xor eax, eax
cmp ebp, ebx
mov dword ptr [esp + 064h], ecx
je near ptr loc_5f99cf
lea ecx, [edi + 0Ch]
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_5f9880:
cmp dword ptr [ecx], ebp
je short loc_5f9896
inc eax
add ecx, 4
cmp eax, 7
jl short loc_5f9880
cmp dword ptr [edi + 028h], ebp
jne near ptr loc_5f99cd
loc_5f9896:
push esi
lea ecx, [esp + 018h]
call near ptr _ZN20CTaskComplexSequenceC2Ev
push 014h
mov dword ptr [esp + 064h], ebx
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 06Ch], esi
cmp esi, ebx
mov byte ptr [esp + 060h], 1
je short loc_5f98d6
mov ecx, esi
call near ptr _ZN12CTaskComplexC2Ev
mov dword ptr [esi], offset ??_7CTaskComplexLeaveAnyCar@@6B@
mov dword ptr [esi + 0Ch], ebx
mov byte ptr [esi + 010h], bl
mov byte ptr [esi + 011h], 1
jmp short loc_5f98d8
loc_5f98d6:
xor esi, esi
loc_5f98d8:
push esi
lea ecx, [esp + 01Ch]
mov byte ptr [esp + 064h], bl
call near ptr _ZN20CTaskComplexSequence7AddTaskEP5CTask
push 014h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 06Ch], eax
cmp eax, ebx
mov byte ptr [esp + 060h], 2
je short loc_5f9908
push 1
mov ecx, eax
call near ptr CTask_86FB5C__constructor
jmp short loc_5f990a
loc_5f9908:
xor eax, eax
loc_5f990a:
push eax
lea ecx, [esp + 01Ch]
mov byte ptr [esp + 064h], bl
call near ptr _ZN20CTaskComplexSequence7AddTaskEP5CTask
mov esi, dword ptr [edi + 028h]
push ebx
call near ptr _Z13FindPlayerPedi
add esp, 4
cmp esi, eax
jne short loc_5f997d
push 030h
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 06Ch], esi
cmp esi, ebx
mov byte ptr [esp + 060h], 3
je short loc_5f996d
push ebx
call near ptr _Z13FindPlayerPedi
mov ecx, dword ptr [eax + 014h]
add esp, 4
cmp ecx, ebx
je short loc_5f9956
lea eax, [ecx + 030h]
jmp short loc_5f9959
loc_5f9956:
add eax, 4
loc_5f9959:
push ebx
push 1
push 040400000h
push eax
push 6
mov ecx, esi
call near ptr _ZN20CTaskSimpleGoToPointC2EiRK7CVectorfbb
jmp short loc_5f996f
loc_5f996d:
xor eax, eax
loc_5f996f:
push eax
lea ecx, [esp + 01Ch]
mov byte ptr [esp + 064h], bl
call near ptr _ZN20CTaskComplexSequence7AddTaskEP5CTask
loc_5f997d:
lea ecx, [esp + 010h]
call near ptr _ZN11CTaskSimpleC2Ev
mov esi, offset _ZTV15CTaskSimpleNone
mov dword ptr [esp + 010h], esi
mov ecx, dword ptr [esp + 068h]
push ebx
push -1
lea edx, [ecx + 0Ch]
push edx
lea eax, [esp + 024h]
push eax
push ebp
mov byte ptr [esp + 074h], 4
call near ptr sub_5f7540
lea ecx, [esp + 010h]
mov byte ptr [esp + 060h], bl
mov dword ptr [esp + 010h], esi
call near ptr _ZN11CTaskSimpleD2Ev
lea ecx, [esp + 018h]
mov dword ptr [esp + 060h], 0FFFFFFFFh
call near ptr _ZN20CTaskComplexSequenceD2Ev
pop esi
loc_5f99cd:
xor eax, eax
loc_5f99cf:
mov ecx, dword ptr [esp + 054h]
pop edi
pop ebp
pop ebx
mov dword ptr fs:[0], ecx
add esp, 054h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
