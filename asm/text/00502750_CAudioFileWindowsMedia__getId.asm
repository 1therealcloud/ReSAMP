.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _CAudioFileWindowsMedia__getId
.text segment byte public use32 'CODE'
_CAudioFileWindowsMedia__getId:
mov eax, dword ptr [ecx + 4]
mov eax, dword ptr [eax + 01Ch]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
