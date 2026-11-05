.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK12CTaskManager16GetTaskSecondaryEi:near
extern _ZNK12CTaskManager21GetSimplestActiveTaskEv:near
public _ZNK16CPedIntelligence11GetTaskDuckEb
public loc_6010d5
public loc_6010fe
.text segment byte public use32 'CODE'
_ZNK16CPedIntelligence11GetTaskDuckEb:
push esi
lea esi, [ecx + 4]
push 1
mov ecx, esi
call near ptr _ZNK12CTaskManager16GetTaskSecondaryEi
test eax, eax
je short loc_6010d5
push 1
mov ecx, esi
call near ptr _ZNK12CTaskManager16GetTaskSecondaryEi
mov edx, dword ptr [eax]
mov ecx, eax
call dword ptr [edx + 010h]
cmp eax, 019Fh
jne short loc_6010d5
push 1
mov ecx, esi
call near ptr _ZNK12CTaskManager16GetTaskSecondaryEi
pop esi
ret 4
loc_6010d5:
mov al, byte ptr [esp + 8]
test al, al
jne short loc_6010fe
mov ecx, esi
call near ptr _ZNK12CTaskManager21GetSimplestActiveTaskEv
mov esi, eax
test esi, esi
je short loc_6010fe
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 010h]
cmp eax, 019Fh
jne short loc_6010fe
mov eax, esi
pop esi
ret 4
loc_6010fe:
xor eax, eax
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
