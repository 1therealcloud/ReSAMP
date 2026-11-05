.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c9e678:byte
public _sub_403310
.text segment byte public use32 'CODE'
_sub_403310:
call dword ptr ds:[unk_c9e678]
ret
.text ends
end
