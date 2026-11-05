.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c924dc:byte
public _RpLightGetClump
.text segment byte public use32 'CODE'
_RpLightGetClump:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr ds:[unk_c924dc]
mov eax, dword ptr [ecx + eax*1]
ret
db 090h,090h
.text ends
end
