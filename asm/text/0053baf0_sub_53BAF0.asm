.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN5CDraw15ms_fLODDistanceE:byte
public _sub_53BAF0
.text segment byte public use32 'CODE'
_sub_53BAF0:
mov eax, dword ptr [esp + 4]
mov dword ptr ds:[_ZN5CDraw15ms_fLODDistanceE], eax
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
