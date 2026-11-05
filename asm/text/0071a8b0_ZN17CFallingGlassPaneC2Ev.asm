.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN17CFallingGlassPaneC2Ev
.text segment byte public use32 'CODE'
_ZN17CFallingGlassPaneC2Ev:
mov eax, ecx
xor ecx, ecx
mov dword ptr [eax + 040h], ecx
mov dword ptr [eax + 044h], ecx
ret
db 090h,090h,090h,090h,090h
.text ends
end
