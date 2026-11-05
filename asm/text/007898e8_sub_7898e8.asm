.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7898e8
public loc_7898ef
public loc_7898fe
.text segment byte public use32 'CODE'
sub_7898e8:
xor eax, eax
cmp dword ptr [ecx + 8], eax
jbe short loc_7898fe
loc_7898ef:
mov edx, dword ptr [ecx + 014h]
mov edx, dword ptr [edx + eax*4]
mov dword ptr [edx + 01Ch], eax
inc eax
cmp eax, dword ptr [ecx + 8]
jb short loc_7898ef
loc_7898fe:
xor eax, eax
ret
.text ends
end
