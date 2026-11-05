.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _isalnum:near
public ___iscsym
public loc_8229b2
.text segment byte public use32 'CODE'
___iscsym:
push dword ptr [esp + 4]
call near ptr _isalnum
test eax, eax
pop ecx
jne short loc_8229b2
cmp dword ptr [esp + 4], 05Fh
je short loc_8229b2
ret
loc_8229b2:
xor eax, eax
inc eax
ret
.text ends
end
