.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK12CTaskManager20FindActiveTaskByTypeEi:near
public _sub_601CC0
public loc_601ce4
public loc_601ce9
public loc_601cfe
.text segment byte public use32 'CODE'
_sub_601CC0:
push esi
lea esi, [ecx + 4]
push 02BDh
mov ecx, esi
call near ptr _ZNK12CTaskManager20FindActiveTaskByTypeEi
test eax, eax
jne short loc_601ce4
push 02BCh
mov ecx, esi
call near ptr _ZNK12CTaskManager20FindActiveTaskByTypeEi
test eax, eax
je short loc_601ce9
loc_601ce4:
mov eax, dword ptr [eax + 0Ch]
pop esi
ret
loc_601ce9:
push 02C5h
mov ecx, esi
call near ptr _ZNK12CTaskManager20FindActiveTaskByTypeEi
test eax, eax
je short loc_601cfe
mov eax, dword ptr [eax + 8]
pop esi
ret
loc_601cfe:
xor eax, eax
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
