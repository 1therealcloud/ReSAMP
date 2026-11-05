.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public dummy_4EC020
.text segment byte public use32 'CODE'
dummy_4EC020:
movzx eax, byte ptr [esp + 4]
shl eax, 5
mov eax, dword ptr [eax + ecx*1 + 0A4h]
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
