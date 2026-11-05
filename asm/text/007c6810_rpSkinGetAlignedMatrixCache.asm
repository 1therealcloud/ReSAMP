.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c978ac:byte
public __rpSkinGetAlignedMatrixCache
.text segment byte public use32 'CODE'
__rpSkinGetAlignedMatrixCache:
mov eax, dword ptr ds:[unk_c978ac]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
