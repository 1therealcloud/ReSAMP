.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_b745cc:byte
extern unk_b745d0:byte
public _sub_5536F0
.text segment byte public use32 'CODE'
_sub_5536F0:
mov dword ptr ds:[unk_b745d0], 0C8E0E0h
mov dword ptr ds:[unk_b745cc], 0C900C8h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
