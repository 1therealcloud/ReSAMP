.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13RwTextureReadPKcS0_:near
public _sub_5DD090
.text segment byte public use32 'CODE'
_sub_5DD090:
push eax
push ecx
call near ptr _Z13RwTextureReadPKcS0_
mov byte ptr [eax + 050h], 2
add esp, 8
mov byte ptr [eax + 051h], 011h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
