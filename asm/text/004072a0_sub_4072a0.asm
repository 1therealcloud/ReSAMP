.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CWorld17ms_aRepeatSectorsE:byte
public sub_4072a0
.text segment byte public use32 'CODE'
sub_4072a0:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr [esp + 4]
and eax, 0Fh
shl eax, 4
and ecx, 0Fh
add eax, ecx
lea eax, [eax + eax*2]
lea eax, [eax*4 + _ZN6CWorld17ms_aRepeatSectorsE]
ret
db 090h,090h
.text ends
end
