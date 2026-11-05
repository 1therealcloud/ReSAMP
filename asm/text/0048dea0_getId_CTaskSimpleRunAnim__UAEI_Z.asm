.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?getId@CTaskSimpleRunAnim@@UAEI@Z
.text segment byte public use32 'CODE'
?getId@CTaskSimpleRunAnim@@UAEI@Z:
movzx eax, word ptr [ecx + 01Ch]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
