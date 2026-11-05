.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN22CScriptResourceManager10InitialiseEv
public loc_47048c
.text segment byte public use32 'CODE'
_ZN22CScriptResourceManager10InitialiseEv:
lea eax, [ecx + 4]
mov ecx, 04Bh
xor edx, edx
lea ebx, [ebx]
loc_47048c:
mov dword ptr [eax - 4], 0FFFFFFFFh
mov word ptr [eax + 4], dx
mov dword ptr [eax], edx
add eax, 0Ch
dec ecx
jne short loc_47048c
ret
db 0C4h,04Dh,0F9h,0FFh,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
