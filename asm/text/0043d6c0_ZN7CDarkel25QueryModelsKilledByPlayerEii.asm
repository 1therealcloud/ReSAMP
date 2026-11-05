.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CDarkel15RegisteredKillsE:byte
public _ZN7CDarkel25QueryModelsKilledByPlayerEii
.text segment byte public use32 'CODE'
_ZN7CDarkel25QueryModelsKilledByPlayerEii:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr [esp + 4]
lea edx, [eax + ecx*2]
mov ax, word ptr [edx*2 + _ZN7CDarkel15RegisteredKillsE]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
