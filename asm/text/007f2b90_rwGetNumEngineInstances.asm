.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c97b20:byte
public __rwGetNumEngineInstances
.text segment byte public use32 'CODE'
__rwGetNumEngineInstances:
mov eax, dword ptr ds:[unk_c97b20]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
