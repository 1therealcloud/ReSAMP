.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_5AF960
.text segment byte public use32 'CODE'
_sub_5AF960:
mov eax, dword ptr [esp + 4]
mov dword ptr [ecx + 0180h], 0
mov dword ptr [ecx + 017Ch], eax
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
