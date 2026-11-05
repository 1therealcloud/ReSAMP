.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c9c400:byte
extern unk_c9c404:byte
public __set_SSE2_enable
.text segment byte public use32 'CODE'
__set_SSE2_enable:
mov eax, dword ptr [esp + 4]
neg eax
sbb eax, eax
and eax, dword ptr ds:[unk_c9c404]
mov dword ptr ds:[unk_c9c400], eax
ret
.text ends
end
