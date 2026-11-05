.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_6D0AC0
.text segment byte public use32 'CODE'
_sub_6D0AC0:
movsx eax, word ptr [esp + 4]
movsx eax, word ptr [ecx + eax*2 + 02FAh]
ret 4
.text ends
end
