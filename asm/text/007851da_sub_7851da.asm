.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdlPv:near
public sub_7851da
.text segment byte public use32 'CODE'
sub_7851da:
push esi
mov esi, ecx
push dword ptr [esi + 8]
call near ptr _ZdlPv
push dword ptr [esi + 010h]
call near ptr _ZdlPv
push dword ptr [esi + 018h]
call near ptr _ZdlPv
push dword ptr [esi + 020h]
call near ptr _ZdlPv
add esp, 010h
pop esi
ret
.text ends
end
