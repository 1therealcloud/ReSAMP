.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN25CAEWaterCannonAudioEntity13SetSplashInfoE7CVectorf
.text segment byte public use32 'CODE'
_ZN25CAEWaterCannonAudioEntity13SetSplashInfoE7CVectorf:
mov edx, dword ptr [esp + 4]
lea eax, [ecx + 080h]
mov dword ptr [eax], edx
mov edx, dword ptr [esp + 8]
mov dword ptr [eax + 4], edx
mov edx, dword ptr [esp + 0Ch]
mov dword ptr [eax + 8], edx
mov eax, dword ptr [esp + 010h]
mov byte ptr [ecx + 07Dh], 1
mov dword ptr [ecx + 08Ch], eax
ret 010h
db 090h,090h,090h,090h,090h
.text ends
end
