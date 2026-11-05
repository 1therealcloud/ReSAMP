.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN5CDraw7ms_fFOVE:byte
public _ZN5CDraw6SetFOVEf
.text segment byte public use32 'CODE'
_ZN5CDraw6SetFOVEf:
mov eax, dword ptr [esp + 4]
mov dword ptr ds:[_ZN5CDraw7ms_fFOVE], eax
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
