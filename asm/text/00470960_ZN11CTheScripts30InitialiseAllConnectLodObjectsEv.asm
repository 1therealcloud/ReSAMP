.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_a44804:byte
public _ZN11CTheScripts30InitialiseAllConnectLodObjectsEv
public loc_47096f
.text segment byte public use32 'CODE'
_ZN11CTheScripts30InitialiseAllConnectLodObjectsEv:
mov eax, offset unk_a44804
mov ecx, 0Ah
or edx, 0FFFFFFFFh
lea ecx, [ecx]
loc_47096f:
mov dword ptr [eax - 4], edx
mov dword ptr [eax], edx
add eax, 8
dec ecx
jne short loc_47096f
ret
db 0C3h,090h,090h,090h,090h
.text ends
end
