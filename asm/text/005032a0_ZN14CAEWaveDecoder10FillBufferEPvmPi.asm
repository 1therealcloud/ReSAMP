.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN13CAEDataStream10FillBufferEPvj:near
public _ZN14CAEWaveDecoder10FillBufferEPvmPi
.text segment byte public use32 'CODE'
_ZN14CAEWaveDecoder10FillBufferEPvmPi:
mov ecx, dword ptr [ecx + 0Ch]
jmp near ptr _ZN13CAEDataStream10FillBufferEPvj
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
