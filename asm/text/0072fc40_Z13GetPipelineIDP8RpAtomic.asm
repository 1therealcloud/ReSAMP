.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _pl253F2F3_Offset:byte
public _Z13GetPipelineIDP8RpAtomic
.text segment byte public use32 'CODE'
_Z13GetPipelineIDP8RpAtomic:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr ds:[_pl253F2F3_Offset]
mov eax, dword ptr [ecx + eax*1]
ret
db 090h,090h
.text ends
end
