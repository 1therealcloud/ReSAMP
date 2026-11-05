.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK12CTaskManager20FindActiveTaskByTypeEi:near
public _sub_63C8B0
public loc_63c8dd
.text segment byte public use32 'CODE'
_sub_63C8B0:
mov eax, dword ptr [esp + 4]
mov eax, dword ptr [eax + 047Ch]
push 02C5h
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager20FindActiveTaskByTypeEi
test eax, eax
je short loc_63c8dd
mov ecx, dword ptr [eax + 028h]
mov edx, dword ptr [esp + 0Ch]
mov dword ptr [edx], ecx
mov eax, dword ptr [eax + 020h]
mov ecx, dword ptr [esp + 8]
mov dword ptr [ecx], eax
loc_63c8dd:
ret 0Ch
.text ends
end
