.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_826f9a:near
public ___CxxLongjmpUnwind@4
.text segment byte public use32 'CODE'
___CxxLongjmpUnwind@4:
mov eax, dword ptr [esp + 4]
push dword ptr [eax + 01Ch]
push dword ptr [eax + 028h]
push 0
push dword ptr [eax + 018h]
call near ptr sub_826f9a
add esp, 010h
ret 4
.text ends
end
