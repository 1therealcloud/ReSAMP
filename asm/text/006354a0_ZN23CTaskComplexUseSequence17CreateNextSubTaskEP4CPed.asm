.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN14CTaskSequences15ms_taskSequenceE:byte
extern _ZN20CTaskComplexSequence17CreateNextSubTaskEP4CPedRiS2_:near
public _ZN23CTaskComplexUseSequence17CreateNextSubTaskEP4CPed
public loc_6354af
.text segment byte public use32 'CODE'
_ZN23CTaskComplexUseSequence17CreateNextSubTaskEP4CPed:
mov eax, ecx
mov ecx, dword ptr [eax + 0Ch]
cmp ecx, -1
jne short loc_6354af
xor eax, eax
ret 4
loc_6354af:
lea edx, [eax + 018h]
push edx
add eax, 010h
push eax
mov eax, dword ptr [esp + 0Ch]
shl ecx, 6
push eax
add ecx, offset _ZN14CTaskSequences15ms_taskSequenceE
call near ptr _ZN20CTaskComplexSequence17CreateNextSubTaskEP4CPedRiS2_
ret 4
db 090h,090h,090h
.text ends
end
