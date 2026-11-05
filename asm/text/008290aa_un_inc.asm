.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ungetc:near
public __un_inc
public loc_8290b6
.text segment byte public use32 'CODE'
__un_inc:
cmp dword ptr [esp + 4], -1
je short loc_8290b6
jmp near ptr _ungetc
loc_8290b6:
ret
.text ends
end
