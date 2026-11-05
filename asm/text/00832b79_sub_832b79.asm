.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ld12cvt:near
extern unk_8e39b8:byte
public sub_832b79
.text segment byte public use32 'CODE'
sub_832b79:
push offset unk_8e39b8
push dword ptr [esp + 0Ch]
push dword ptr [esp + 0Ch]
call near ptr __ld12cvt
add esp, 0Ch
ret
.text ends
end
