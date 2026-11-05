.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8e3480:byte
extern unk_8e3484:byte
public __GET_RTERRMSG
public loc_82d69d
public loc_82d6ac
public loc_82d6be
.text segment byte public use32 'CODE'
__GET_RTERRMSG:
mov ecx, dword ptr [esp + 4]
xor eax, eax
loc_82d69d:
cmp ecx, dword ptr [eax*8 + unk_8e3480]
je short loc_82d6ac
inc eax
cmp eax, 012h
jb short loc_82d69d
loc_82d6ac:
shl eax, 3
cmp ecx, dword ptr [eax + unk_8e3480]
jne short loc_82d6be
mov eax, dword ptr [eax + unk_8e3484]
ret
loc_82d6be:
xor eax, eax
ret
.text ends
end
