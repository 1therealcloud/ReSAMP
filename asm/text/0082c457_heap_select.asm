.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c9ac08:byte
extern unk_c9ac14:byte
public ___heap_select
public loc_82c46d
.text segment byte public use32 'CODE'
___heap_select:
cmp dword ptr ds:[unk_c9ac08], 2
jne short loc_82c46d
cmp dword ptr ds:[unk_c9ac14], 5
jb short loc_82c46d
xor eax, eax
inc eax
ret
loc_82c46d:
push 3
pop eax
ret
.text ends
end
