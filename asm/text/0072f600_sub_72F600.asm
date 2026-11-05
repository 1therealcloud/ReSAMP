.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_72F600
.text segment byte public use32 'CODE'
_sub_72F600:
mov eax, dword ptr [ecx + 040h]
dec eax
mov dword ptr [ecx + 040h], eax
lea eax, [ecx + eax*4]
ret
db 090h,090h,090h,090h,090h
.text ends
end
