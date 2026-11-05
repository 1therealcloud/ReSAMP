.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _isalpha:near
public ___iscsymf
public loc_822998
.text segment byte public use32 'CODE'
___iscsymf:
push dword ptr [esp + 4]
call near ptr _isalpha
test eax, eax
pop ecx
jne short loc_822998
cmp dword ptr [esp + 4], 05Fh
je short loc_822998
ret
loc_822998:
xor eax, eax
inc eax
ret
.text ends
end
