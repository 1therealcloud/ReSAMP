.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK12CTaskManager20FindActiveTaskByTypeEi:near
public _ZN4CPed14GetHoldingTaskEv
public loc_5e02d4
.text segment byte public use32 'CODE'
_ZN4CPed14GetHoldingTaskEv:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 047Ch]
push 0133h
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager20FindActiveTaskByTypeEi
test eax, eax
jne short loc_5e02d4
mov eax, dword ptr [esi + 047Ch]
push 0134h
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager20FindActiveTaskByTypeEi
test eax, eax
jne short loc_5e02d4
mov esi, dword ptr [esi + 047Ch]
push 0135h
lea ecx, [esi + 4]
call near ptr _ZNK12CTaskManager20FindActiveTaskByTypeEi
loc_5e02d4:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
