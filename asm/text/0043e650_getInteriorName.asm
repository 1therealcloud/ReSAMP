.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CEntryExit13ms_spawnPointE:byte
extern _ZN17CEntryExitManager21ms_entryExitStackPosnE:byte
extern unk_96a718:byte
extern unk_96a71c:byte
public _getInteriorName
public loc_43e687
public loc_43e689
.text segment byte public use32 'CODE'
_getInteriorName:
mov edx, dword ptr ds:[_ZN10CEntryExit13ms_spawnPointE]
mov eax, ecx
mov cl, byte ptr [edx + 032h]
test cl, cl
je short loc_43e687
cmp byte ptr [eax], 0
je short loc_43e687
mov cl, byte ptr [eax + 032h]
test cl, cl
je short loc_43e689
mov ecx, dword ptr ds:[_ZN17CEntryExitManager21ms_entryExitStackPosnE]
cmp ecx, 1
jle short loc_43e689
cmp dword ptr [ecx*4 + unk_96a71c], edx
jne short loc_43e689
mov eax, dword ptr [ecx*4 + unk_96a718]
ret
loc_43e687:
xor eax, eax
loc_43e689:
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
