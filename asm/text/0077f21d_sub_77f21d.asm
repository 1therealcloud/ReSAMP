.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_77f21d
public loc_77f235
public loc_77f23a
.text segment byte public use32 'CODE'
sub_77f21d:
cmp dword ptr [ecx + 8], 014h
jb short loc_77f235
mov eax, dword ptr [ecx + 0Ch]
cmp dword ptr [eax], 014h
jb short loc_77f235
mov ecx, dword ptr [esp + 4]
mov dword ptr [ecx], eax
xor eax, eax
jmp short loc_77f23a
loc_77f235:
mov eax, 088760B59h
loc_77f23a:
ret 4
.text ends
end
