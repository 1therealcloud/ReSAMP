.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _RxClusterSetAttributes
public loc_805702
.text segment byte public use32 'CODE'
_RxClusterSetAttributes:
mov eax, dword ptr [esp + 4]
xor ecx, ecx
test eax, eax
je short loc_805702
mov ecx, dword ptr [esp + 8]
mov dword ptr [eax + 018h], ecx
ret
loc_805702:
mov eax, ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
