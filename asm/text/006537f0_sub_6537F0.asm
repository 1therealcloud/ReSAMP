.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CGeneral27GetRadianAngleBetweenPointsEffff:near
public _sub_6537F0
.text segment byte public use32 'CODE'
_sub_6537F0:
mov eax, dword ptr [ecx + 018h]
mov ecx, dword ptr [ecx + 014h]
push 0
push 0
push eax
push ecx
call near ptr _ZN8CGeneral27GetRadianAngleBetweenPointsEffff
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
