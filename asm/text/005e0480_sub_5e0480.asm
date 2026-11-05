.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK12CTaskManager20FindActiveTaskByTypeEi:near
public sub_5e0480
public loc_5e04a6
.text segment byte public use32 'CODE'
sub_5e0480:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 047Ch]
push 01AAh
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager20FindActiveTaskByTypeEi
test eax, eax
je short loc_5e04a6
mov edx, dword ptr [eax]
push 0
push 1
push esi
mov ecx, eax
call dword ptr [edx + 018h]
loc_5e04a6:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
