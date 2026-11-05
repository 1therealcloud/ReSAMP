.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_821540
.text segment byte public use32 'CODE'
sub_821540:
pop eax
pop ecx
xchg dword ptr [esp], eax
jmp eax
.text ends
end
