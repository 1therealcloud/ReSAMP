.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c9e465:byte
public _sub_402FE3
.text segment byte public use32 'CODE'
_sub_402FE3:
push eax
push ebx
call dword ptr ds:[unk_c9e465]
ret
.text ends
end
