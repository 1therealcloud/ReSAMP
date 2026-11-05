.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c9abe0:byte
public sub_820ce6
public loc_820cf4
public loc_820d01
public loc_820d05
public loc_820d09
.text segment byte public use32 'CODE'
sub_820ce6:
cmp dword ptr ds:[unk_c9abe0], 0
mov eax, offset unk_c9abe0
je short loc_820d01
loc_820cf4:
mov edx, dword ptr [eax]
cmp edx, ecx
je short loc_820d05
mov eax, edx
cmp dword ptr [eax], 0
jne short loc_820cf4
loc_820d01:
cmp dword ptr [eax], ecx
jne short loc_820d09
loc_820d05:
mov ecx, dword ptr [ecx]
mov dword ptr [eax], ecx
loc_820d09:
ret
.text ends
end
