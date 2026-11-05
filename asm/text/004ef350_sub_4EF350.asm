.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN19CAEAudioEnvironment27GetPositionRelativeToCameraEP7CVectorS1_:near
public _sub_4EF350
public loc_4ef36b
.text segment byte public use32 'CODE'
_sub_4EF350:
mov al, byte ptr [ecx + 056h]
add ecx, 024h
test al, 1
jne short loc_4ef36b
mov eax, dword ptr [esp + 4]
push ecx
push eax
call near ptr _ZN19CAEAudioEnvironment27GetPositionRelativeToCameraEP7CVectorS1_
add esp, 8
ret 4
loc_4ef36b:
mov eax, dword ptr [ecx]
mov edx, dword ptr [esp + 4]
mov dword ptr [edx], eax
mov eax, dword ptr [ecx + 4]
mov dword ptr [edx + 4], eax
mov ecx, dword ptr [ecx + 8]
mov dword ptr [edx + 8], ecx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
