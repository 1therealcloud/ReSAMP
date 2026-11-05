.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_780e74:near
extern unk_87adf8:byte
public sub_780ef8
.text segment byte public use32 'CODE'
sub_780ef8:
call near ptr sub_780e74
and dword ptr [ecx + 010h], 0
and dword ptr [ecx + 014h], 0
mov dword ptr [ecx], offset unk_87adf8
mov eax, ecx
ret
.text ends
end
