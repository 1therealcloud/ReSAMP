.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c9e3c3:byte
extern unk_c9e418:byte
public _sub_402B4B
.text segment byte public use32 'CODE'
_sub_402B4B:
lea esi, ds:[unk_c9e418]
push dword ptr [esi]
lea esi, ds:[unk_c9e3c3]
call dword ptr [esi]
ret
.text ends
end
