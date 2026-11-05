.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?getId@CTaskComplexJump@@UAEI@Z
.text segment byte public use32 'CODE'
?getId@CTaskComplexJump@@UAEI@Z:
mov eax, 0D3h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
