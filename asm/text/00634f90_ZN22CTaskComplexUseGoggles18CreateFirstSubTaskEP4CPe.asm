.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN18CTaskSimpleRunAnimC2E12AssocGroupId11AnimationIdfiPKcb:near
extern _ZN5CTasknwEj:near
extern _eh_handler_634f90:near
extern aGogglesoff:byte
extern aGoggleson:byte
public _ZN22CTaskComplexUseGoggles18CreateFirstSubTaskEP4CPe
public loc_634fe8
public loc_63500c
public loc_635030
.text segment byte public use32 'CODE'
_ZN22CTaskComplexUseGoggles18CreateFirstSubTaskEP4CPe:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_634f90
push eax
mov eax, dword ptr [esp + 010h]
mov dword ptr fs:[0], esp
mov ecx, dword ptr [eax + 0480h]
mov byte ptr [ecx + 085h], 1
mov ecx, dword ptr [eax + 04FCh]
test ecx, ecx
push 020h
jne short loc_634fe8
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 010h], eax
test eax, eax
mov dword ptr [esp + 8], 0
je short loc_635030
push 0
push offset aGoggleson
push 0645h
jmp short loc_63500c
loc_634fe8:
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 010h], eax
test eax, eax
mov dword ptr [esp + 8], 1
je short loc_635030
push 0
push offset aGogglesoff
push 0646h
loc_63500c:
push 040800000h
push 0E0h
mov ecx, eax
push 020h
call near ptr _ZN18CTaskSimpleRunAnimC2E12AssocGroupId11AnimationIdfiPKcb
db 08Bh,04Ch,024h,00h ; mov ecx, dword ptr [esp]
mov dword ptr fs:[0], ecx
add esp, 0Ch
ret 4
loc_635030:
db 08Bh,04Ch,024h,00h ; mov ecx, dword ptr [esp]
xor eax, eax
mov dword ptr fs:[0], ecx
add esp, 0Ch
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
