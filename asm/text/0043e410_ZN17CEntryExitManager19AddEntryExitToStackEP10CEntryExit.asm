.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17CEntryExitManager17ms_entryExitStackE:byte
extern _ZN17CEntryExitManager21ms_entryExitStackPosnE:byte
extern unk_96a71c:byte
public _ZN17CEntryExitManager19AddEntryExitToStackEP10CEntryExit
public loc_43e41f
public loc_43e438
public loc_43e44c
.text segment byte public use32 'CODE'
_ZN17CEntryExitManager19AddEntryExitToStackEP10CEntryExit:
mov edx, dword ptr [esp + 4]
mov eax, dword ptr [edx + 038h]
test eax, eax
mov ecx, edx
je short loc_43e41f
mov ecx, eax
loc_43e41f:
mov eax, dword ptr ds:[_ZN17CEntryExitManager21ms_entryExitStackPosnE]
test eax, eax
jle short loc_43e438
cmp dword ptr [eax*4 + unk_96a71c], ecx
jne short loc_43e438
dec eax
mov dword ptr ds:[_ZN17CEntryExitManager21ms_entryExitStackPosnE], eax
ret
loc_43e438:
push ebx
mov bl, byte ptr [ecx + 032h]
test bl, bl
pop ebx
jne short loc_43e44c
mov dword ptr ds:[_ZN17CEntryExitManager21ms_entryExitStackPosnE], 0
ret
loc_43e44c:
mov dword ptr [eax*4 + _ZN17CEntryExitManager17ms_entryExitStackE], edx
inc eax
mov dword ptr ds:[_ZN17CEntryExitManager21ms_entryExitStackPosnE], eax
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
