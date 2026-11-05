.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _pl253F2F5_TK:byte
public _sub_7316E0
.text segment byte public use32 'CODE'
_sub_7316E0:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr [esp + 4]
mov edx, dword ptr ds:[_pl253F2F5_TK]
mov dword ptr [edx + ecx*1], eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
