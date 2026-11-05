.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CCamera__GetZoomFactor
.text segment byte public use32 'CODE'
CCamera__GetZoomFactor:
movzx eax, byte ptr [ecx + 059h]
imul eax, eax, 0238h
fld dword ptr [eax + ecx*1 + 0228h]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
