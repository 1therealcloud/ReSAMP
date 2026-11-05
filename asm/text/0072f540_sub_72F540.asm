.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _sub_72E980:near
extern unk_c87b40:byte
extern unk_c87b88:byte
public _sub_72F540
.text segment byte public use32 'CODE'
_sub_72F540:
push esi
mov ecx, offset unk_c87b88
call near ptr _sub_72E980
mov ecx, offset unk_c87b40
mov esi, eax
call near ptr _sub_72E980
add eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h
.text ends
end
