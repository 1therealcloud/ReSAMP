.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CAnimManager14ms_aAnimationsE:byte
public _sub_4CDE50
.text segment byte public use32 'CODE'
_sub_4CDE50:
mov eax, dword ptr [esp + 4]
lea eax, [eax + eax*2]
lea eax, [eax*8 + _ZN12CAnimManager14ms_aAnimationsE]
ret
db 090h
.text ends
end
