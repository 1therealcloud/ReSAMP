.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CPad15m_bDebugCamPCOnE:byte
public CPad__func_53ED80
.text segment byte public use32 'CODE'
CPad__func_53ED80:
mov al, byte ptr [esp + 4]
mov byte ptr ds:[_ZN4CPad15m_bDebugCamPCOnE], al
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
