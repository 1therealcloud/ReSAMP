.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_b745cc:byte
extern unk_b745d0:byte
extern unk_c8e0e0:byte
extern unk_c900c8:byte
public _sub_5536F0
.text segment byte public use32 'CODE'
_sub_5536F0:
mov dword ptr ds:[unk_b745d0], offset unk_c8e0e0
mov dword ptr ds:[unk_b745cc], offset unk_c900c8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
