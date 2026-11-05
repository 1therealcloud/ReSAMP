.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_463410
.text segment byte public use32 'CODE'
_sub_463410:
mov eax, dword ptr [esp + 4]
mov dl, byte ptr [esp + 8]
shl eax, 5
mov byte ptr [eax + ecx*1 + 4], dl
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
