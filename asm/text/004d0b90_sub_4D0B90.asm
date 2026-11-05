.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ftol2:near
extern unk_858b34:byte
extern unk_858b8c:byte
public _sub_4D0B90
.text segment byte public use32 'CODE'
_sub_4D0B90:
fld dword ptr [esp + 4]
fmul dword ptr ds:[unk_858b34]
fadd dword ptr ds:[unk_858b8c]
jmp near ptr __ftol2
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
