.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskManager16SetTaskSecondaryEP5CTaski:near
extern _ZN18CTaskSimpleRunAnimC2E12AssocGroupId11AnimationIdfb:near
extern _ZN20CTaskSimpleGoToPointC2EiRK7CVectorfbb:near
extern _ZN4CPad6GetPadEi:near
extern _ZN5CTasknwEj:near
extern _ZNK12CTaskManager16GetTaskSecondaryEi:near
extern _ZNK4CPed8IsPlayerEv:near
extern _eh_handler_66c0d0:near
public _ZN27CTaskComplexGotoDoorAndOpen17CreateNextSubTaskEP4CPed
public loc_66c121
public loc_66c136
public loc_66c17f
public loc_66c181
public loc_66c19a
public loc_66c1cc
public loc_66c1ce
public loc_66c1d4
.text segment byte public use32 'CODE'
_ZN27CTaskComplexGotoDoorAndOpen17CreateNextSubTaskEP4CPed:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_66c0d0
push eax
mov dword ptr fs:[0], esp
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
push edi
xor edi, edi
call dword ptr [eax + 010h]
cmp eax, 0384h
jne near ptr loc_66c1d4
test byte ptr [esi + 034h], 2
je short loc_66c136
mov ecx, dword ptr [esp + 018h]
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_66c121
push edi
call near ptr _ZN4CPad6GetPadEi
add esp, 4
or byte ptr [eax + 010Eh], 8
loc_66c121:
xor eax, eax
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 0Ch
ret 4
loc_66c136:
mov edi, dword ptr [esp + 018h]
mov eax, dword ptr [edi + 047Ch]
push 4
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager16GetTaskSecondaryEi
test eax, eax
jne short loc_66c19a
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_66c17f
push 0
push 041000000h
push 099h
push 0
mov ecx, eax
call near ptr _ZN18CTaskSimpleRunAnimC2E12AssocGroupId11AnimationIdfb
jmp short loc_66c181
loc_66c17f:
xor eax, eax
loc_66c181:
mov ecx, dword ptr [edi + 047Ch]
push 4
push eax
add ecx, 4
mov dword ptr [esp + 018h], 0FFFFFFFFh
call near ptr _ZN12CTaskManager16SetTaskSecondaryEP5CTaski
loc_66c19a:
push 030h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
test eax, eax
mov dword ptr [esp + 010h], 1
je short loc_66c1cc
push 0
push 0
push 03E4CCCCDh
lea ecx, [esi + 01Ch]
push ecx
push 4
mov ecx, eax
call near ptr _ZN20CTaskSimpleGoToPointC2EiRK7CVectorfbb
jmp short loc_66c1ce
loc_66c1cc:
xor eax, eax
loc_66c1ce:
mov edi, eax
or byte ptr [esi + 034h], 2
loc_66c1d4:
mov ecx, dword ptr [esp + 8]
mov eax, edi
pop edi
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
