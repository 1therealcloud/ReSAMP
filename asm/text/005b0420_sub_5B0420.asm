.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_4ce040:near
extern unk_bc4020:byte
public _sub_5B0420
.text segment byte public use32 'CODE'
_sub_5B0420:
mov eax, dword ptr [esp + 4]
push eax
mov ecx, offset unk_bc4020
call near ptr sub_4ce040
or byte ptr [eax + 0Ah], 2
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
