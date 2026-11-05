.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CStreaming28SetMissionDoesntRequireModelEi:near
public _ZN10CStreaming34SetMissionDoesntRequireSpecialCharEi
.text segment byte public use32 'CODE'
_ZN10CStreaming34SetMissionDoesntRequireSpecialCharEi:
mov eax, dword ptr [esp + 4]
add eax, 0122h
mov dword ptr [esp + 4], eax
jmp near ptr _ZN10CStreaming28SetMissionDoesntRequireModelEi
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
