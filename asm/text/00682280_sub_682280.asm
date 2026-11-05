.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK12CTaskManager20FindActiveTaskByTypeEi:near
public _sub_682280
public loc_6822ab
.text segment byte public use32 'CODE'
_sub_682280:
mov eax, dword ptr [ecx + 038h]
test eax, eax
je short loc_6822ab
mov ecx, dword ptr [ecx + 034h]
mov eax, dword ptr [eax + 047Ch]
push ecx
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager20FindActiveTaskByTypeEi
test eax, eax
je short loc_6822ab
mov eax, dword ptr [eax + 038h]
cmp eax, dword ptr [esp + 4]
jne short loc_6822ab
mov al, 1
ret 4
loc_6822ab:
xor al, al
ret 4
.text ends
end
