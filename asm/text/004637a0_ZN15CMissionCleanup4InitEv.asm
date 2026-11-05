.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN15CMissionCleanup4InitEv
public loc_4637b0
.text segment byte public use32 'CODE'
_ZN15CMissionCleanup4InitEv:
mov eax, ecx
xor edx, edx
mov byte ptr [eax + 0258h], dl
mov ecx, 04Bh
nop
loc_4637b0:
mov byte ptr [eax], dl
mov dword ptr [eax + 4], edx
add eax, 8
dec ecx
jne short loc_4637b0
ret
db 090h,090h,090h,090h
.text ends
end
