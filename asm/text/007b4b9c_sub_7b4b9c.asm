.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7b488c:near
public sub_7b4b9c
.text segment byte public use32 'CODE'
sub_7b4b9c:
mov eax, dword ptr [ecx + 098h]
push 0
push 0
push dword ptr [eax + 4]
push dword ptr [eax + 0Ch]
push dword ptr [eax + 8]
push dword ptr [eax + 010h]
push 0Fh
call near ptr sub_7b488c
ret
.text ends
end
