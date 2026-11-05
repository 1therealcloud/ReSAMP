.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN19CAEAudioEnvironment27GetPositionRelativeToCameraEP7CVectorS1_:near
public _ZN19CAEAudioEnvironment27GetPositionRelativeToCameraEP7CVectorP10CPlaceable
public loc_4d8357
.text segment byte public use32 'CODE'
_ZN19CAEAudioEnvironment27GetPositionRelativeToCameraEP7CVectorP10CPlaceable:
mov ecx, dword ptr [esp + 8]
mov eax, dword ptr [ecx + 014h]
test eax, eax
je short loc_4d8357
add eax, 030h
mov dword ptr [esp + 8], eax
jmp near ptr _ZN19CAEAudioEnvironment27GetPositionRelativeToCameraEP7CVectorS1_
loc_4d8357:
lea eax, [ecx + 4]
mov dword ptr [esp + 8], eax
jmp near ptr _ZN19CAEAudioEnvironment27GetPositionRelativeToCameraEP7CVectorS1_
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
