.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __rxPipelineOpen:near
extern unk_c9bc60:byte
public __rwRenderPipelineOpen
.text segment byte public use32 'CODE'
__rwRenderPipelineOpen:
mov eax, dword ptr [esp + 8]
mov dword ptr ds:[unk_c9bc60], eax
call near ptr __rxPipelineOpen
mov ecx, dword ptr [esp + 4]
neg eax
sbb eax, eax
and eax, ecx
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
