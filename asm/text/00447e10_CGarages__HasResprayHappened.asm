.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_96c096:byte
public CGarages__HasResprayHappened
.text segment byte public use32 'CODE'
CGarages__HasResprayHappened:
movsx edx, word ptr [esp + 4]
imul edx, edx, 0D8h
mov cl, byte ptr [edx + unk_96c096]
lea edx, [edx + unk_96c096]
mov al, cl
shr al, 2
and cl, 0FBh
and al, 1
mov byte ptr [edx], cl
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
