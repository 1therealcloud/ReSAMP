.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17CEntryExitManager17mp_poolEntryExitsE:byte
public _ZN17CEntryExitManager10SetEnabledEib
public loc_43f9e7
public loc_43f9ee
public loc_43f9fb
.text segment byte public use32 'CODE'
_ZN17CEntryExitManager10SetEnabledEib:
mov ecx, dword ptr ds:[_ZN17CEntryExitManager17mp_poolEntryExitsE]
mov edx, dword ptr [ecx + 4]
mov eax, dword ptr [esp + 4]
cmp byte ptr [eax + edx*1], 0
jns short loc_43f9e7
xor eax, eax
jmp short loc_43f9ee
loc_43f9e7:
mov edx, dword ptr [ecx]
imul eax, eax, 03Ch
add eax, edx
loc_43f9ee:
mov cl, byte ptr [esp + 8]
test cl, cl
je short loc_43f9fb
or byte ptr [eax + 031h], 040h
ret
loc_43f9fb:
and byte ptr [eax + 031h], 0BFh
ret
.text ends
end
