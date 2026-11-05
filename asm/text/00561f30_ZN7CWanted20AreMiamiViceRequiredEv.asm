.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN7CWanted20AreMiamiViceRequiredEv
.text segment byte public use32 'CODE'
_ZN7CWanted20AreMiamiViceRequiredEv:
mov edx, dword ptr [ecx + 02Ch]
xor eax, eax
cmp edx, 3
setge al
ret
db 090h,090h,090h,090h
.text ends
end
