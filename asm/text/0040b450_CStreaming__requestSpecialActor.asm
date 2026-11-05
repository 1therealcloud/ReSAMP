.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CStreaming19RequestSpecialModelEiPKci:near
public CStreaming__requestSpecialActor
.text segment byte public use32 'CODE'
CStreaming__requestSpecialActor:
mov edx, dword ptr [esp + 4]
add edx, 0122h
mov dword ptr [esp + 4], edx
jmp near ptr _ZN10CStreaming19RequestSpecialModelEiPKci
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
