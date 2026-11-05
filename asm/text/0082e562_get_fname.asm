.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8e35c0:byte
extern unk_8e35c4:byte
public __get_fname
public loc_82e564
public loc_82e57a
.text segment byte public use32 'CODE'
__get_fname:
xor eax, eax
loc_82e564:
mov ecx, dword ptr [eax*8 + unk_8e35c0]
cmp ecx, dword ptr [esp + 4]
je short loc_82e57a
inc eax
cmp eax, 01Dh
jl short loc_82e564
xor eax, eax
ret
loc_82e57a:
mov eax, dword ptr [eax*8 + unk_8e35c4]
ret
.text ends
end
