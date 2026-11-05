.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK12CTaskManager14FindTaskByTypeEii:near
public _sub_5FECE0
public loc_5fed01
.text segment byte public use32 'CODE'
_sub_5FECE0:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
lea esi, [ecx + 4]
push edi
push 1
mov ecx, esi
call near ptr _ZNK12CTaskManager14FindTaskByTypeEii
test eax, eax
jne short loc_5fed01
push edi
push 2
mov ecx, esi
call near ptr _ZNK12CTaskManager14FindTaskByTypeEii
loc_5fed01:
pop edi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
