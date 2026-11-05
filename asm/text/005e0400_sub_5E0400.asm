.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK12CTaskManager20FindActiveTaskByTypeEi:near
extern dummy_691700:near
public _sub_5E0400
public loc_5e0448
public loc_5e0450
.text segment byte public use32 'CODE'
_sub_5E0400:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 047Ch]
push 0133h
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager20FindActiveTaskByTypeEi
test eax, eax
jne short loc_5e0448
mov eax, dword ptr [esi + 047Ch]
push 0134h
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager20FindActiveTaskByTypeEi
test eax, eax
jne short loc_5e0448
mov esi, dword ptr [esi + 047Ch]
push 0135h
lea ecx, [esi + 4]
call near ptr _ZNK12CTaskManager20FindActiveTaskByTypeEi
test eax, eax
je short loc_5e0450
loc_5e0448:
mov ecx, eax
pop esi
jmp near ptr dummy_691700
loc_5e0450:
xor al, al
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
