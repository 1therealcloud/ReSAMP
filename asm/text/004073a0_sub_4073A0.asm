.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_4073A0
.text segment byte public use32 'CODE'
_sub_4073A0:
movsx eax, byte ptr [ecx + 04Eh]
mov ecx, dword ptr [esp + 4]
mov edx, 1
shl edx, cl
db 085h,0C2h ; test edx, eax
setne al
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
