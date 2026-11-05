.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?__ArrayUnwind@@YGXPAXIHP6EX0@Z@Z:near
public sub_821d7a
public loc_821d91
.text segment byte public use32 'CODE'
sub_821d7a:
cmp dword ptr [ebp - 01Ch], 0
jne short loc_821d91
push dword ptr [ebp + 018h]
push dword ptr [ebp - 020h]
push dword ptr [ebp + 0Ch]
push dword ptr [ebp + 8]
call near ptr ?__ArrayUnwind@@YGXPAXIHP6EX0@Z@Z
loc_821d91:
ret
.text ends
end
