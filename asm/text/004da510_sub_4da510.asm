.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern g_blendDist_:byte
extern unk_858c58:byte
extern unk_8ad914:byte
public sub_4da510
.text segment byte public use32 'CODE'
sub_4da510:
movzx eax, byte ptr [esp + 4]
shl eax, 4
fild dword ptr [eax + unk_8ad914]
fmul dword ptr ds:[unk_858c58]
fldlg2
fxch st(1)
fyl2x
fmul dword ptr ds:[g_blendDist_]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
