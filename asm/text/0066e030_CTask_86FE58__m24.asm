.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_668d50:near
public CTask_86FE58__m24
.text segment byte public use32 'CODE'
CTask_86FE58__m24:
and byte ptr [ecx + 02Ch], 0FEh
mov dword ptr [esp + 4], 0384h
jmp near ptr sub_668d50
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
