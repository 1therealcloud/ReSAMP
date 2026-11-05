.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_86c2f4:byte
extern unk_b7c544:byte
public _sub_5DEAF0
.text segment byte public use32 'CODE'
_sub_5DEAF0:
fld dword ptr ds:[unk_b7c544]
fmul dword ptr ds:[unk_86c2f4]
ret
db 090h,090h,090h
.text ends
end
