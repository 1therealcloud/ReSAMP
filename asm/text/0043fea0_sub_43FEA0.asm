.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17CEntryExitManager13LinkEntryExitEP10CEntryExit:near
extern _ZN17CEntryExitManager17mp_poolEntryExitsE:byte
extern _sub_43FDB0:near
public _sub_43FEA0
public loc_43fed0
public loc_43fee0
.text segment byte public use32 'CODE'
_sub_43FEA0:
mov eax, dword ptr [esp + 4]
push 4
push 0
push eax
call near ptr _ZN17CEntryExitManager13LinkEntryExitEP10CEntryExit
add esp, 0Ch
cmp eax, -1
je short loc_43fee0
mov ecx, dword ptr ds:[_ZN17CEntryExitManager17mp_poolEntryExitsE]
mov edx, dword ptr [ecx + 4]
cmp byte ptr [eax + edx*1], 0
jns short loc_43fed0
xor eax, eax
mov dword ptr [esp + 4], eax
jmp near ptr _sub_43FDB0
loc_43fed0:
mov edx, dword ptr [ecx]
imul eax, eax, 03Ch
add eax, edx
mov dword ptr [esp + 4], eax
jmp near ptr _sub_43FDB0
loc_43fee0:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
