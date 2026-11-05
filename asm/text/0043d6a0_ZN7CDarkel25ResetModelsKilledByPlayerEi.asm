.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CDarkel15RegisteredKillsE:byte
public _ZN7CDarkel25ResetModelsKilledByPlayerEi
public loc_43d6b0
.text segment byte public use32 'CODE'
_ZN7CDarkel25ResetModelsKilledByPlayerEi:
mov eax, dword ptr [esp + 4]
lea eax, [eax*2 + _ZN7CDarkel15RegisteredKillsE]
mov ecx, 0320h
loc_43d6b0:
mov word ptr [eax], 0
add eax, 4
dec ecx
jne short loc_43d6b0
ret
db 090h,090h,090h,090h
.text ends
end
