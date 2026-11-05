.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN27CTaskComplexGotoDoorAndOpen13MakeAbortableEP4CPediPK6CEvent
public loc_66bc97
.text segment byte public use32 'CODE'
_ZN27CTaskComplexGotoDoorAndOpen13MakeAbortableEP4CPediPK6CEvent:
cmp dword ptr [esp + 8], 2
jne short loc_66bc97
mov ecx, dword ptr [ecx + 8]
mov eax, dword ptr [ecx]
mov dword ptr [esp + 8], 2
jmp dword ptr [eax + 018h]
loc_66bc97:
xor al, al
ret 0Ch
db 090h,090h,090h,090h
.text ends
end
