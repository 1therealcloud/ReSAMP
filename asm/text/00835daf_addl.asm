.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ___addl
public loc_835dc5
public loc_835dc8
.text segment byte public use32 'CODE'
___addl:
mov edx, dword ptr [esp + 4]
push esi
mov esi, dword ptr [esp + 0Ch]
lea ecx, [edx + esi*1]
xor eax, eax
cmp ecx, edx
jb short loc_835dc5
cmp ecx, esi
jae short loc_835dc8
loc_835dc5:
xor eax, eax
inc eax
loc_835dc8:
mov edx, dword ptr [esp + 010h]
mov dword ptr [edx], ecx
pop esi
ret
.text ends
end
