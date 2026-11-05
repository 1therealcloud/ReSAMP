.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _strncnt_0
public loc_834b76
public loc_834b81
public loc_834b82
.text segment byte public use32 'CODE'
_strncnt_0:
mov ecx, dword ptr [esp + 4]
test ecx, ecx
je short loc_834b81
loc_834b76:
dec ecx
cmp byte ptr [eax], 0
je short loc_834b82
inc eax
test ecx, ecx
jne short loc_834b76
loc_834b81:
dec ecx
loc_834b82:
mov eax, dword ptr [esp + 4]
sub eax, ecx
dec eax
ret
.text ends
end
