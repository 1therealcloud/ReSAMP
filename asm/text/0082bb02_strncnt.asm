.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _strncnt
public loc_82bb0a
public loc_82bb15
public loc_82bb16
.text segment byte public use32 'CODE'
_strncnt:
mov ecx, dword ptr [esp + 4]
test ecx, ecx
je short loc_82bb15
loc_82bb0a:
dec ecx
cmp byte ptr [eax], 0
je short loc_82bb16
inc eax
test ecx, ecx
jne short loc_82bb0a
loc_82bb15:
dec ecx
loc_82bb16:
mov eax, dword ptr [esp + 4]
sub eax, ecx
dec eax
ret
.text ends
end
