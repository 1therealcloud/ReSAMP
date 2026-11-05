.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_833a20:near
extern unk_c9af90:byte
public ___buffer_overrun
.text segment byte public use32 'CODE'
___buffer_overrun:
push 0
push 1
call near ptr sub_833a20
pop ecx
pop ecx
ret
mov ecx, dword ptr [esp + 4]
mov eax, dword ptr ds:[unk_c9af90]
mov dword ptr ds:[unk_c9af90], ecx
ret
.text ends
end
