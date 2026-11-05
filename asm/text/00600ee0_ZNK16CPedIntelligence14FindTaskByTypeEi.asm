.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK12CTaskManager14FindTaskByTypeEii:near
public _ZNK16CPedIntelligence14FindTaskByTypeEi
public loc_600f21
.text segment byte public use32 'CODE'
_ZNK16CPedIntelligence14FindTaskByTypeEi:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
lea esi, [ecx + 4]
push edi
push 4
mov ecx, esi
call near ptr _ZNK12CTaskManager14FindTaskByTypeEii
test eax, eax
jne short loc_600f21
push edi
push 3
mov ecx, esi
call near ptr _ZNK12CTaskManager14FindTaskByTypeEii
test eax, eax
jne short loc_600f21
push edi
push 1
mov ecx, esi
call near ptr _ZNK12CTaskManager14FindTaskByTypeEii
test eax, eax
jne short loc_600f21
push edi
push 2
mov ecx, esi
call near ptr _ZNK12CTaskManager14FindTaskByTypeEii
test eax, eax
jne short loc_600f21
loc_600f21:
pop edi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
