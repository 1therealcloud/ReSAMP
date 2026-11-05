.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z22GetPedAttractorManagerv:near
extern _sub_5EBA30:near
extern unk_c3a1a0:byte
extern unk_c3ab00:byte
public _sub_6F9E80
.text segment byte public use32 'CODE'
_sub_6F9E80:
mov eax, dword ptr [esp + 4]
mov byte ptr [eax + unk_c3a1a0], 0
shl eax, 6
add eax, offset unk_c3ab00
push eax
call near ptr _Z22GetPedAttractorManagerv
mov ecx, eax
call near ptr _sub_5EBA30
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
