.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _RxLockedPipeGetEntryPoint
public loc_8070f6
public loc_8070f8
.text segment byte public use32 'CODE'
_RxLockedPipeGetEntryPoint:
mov edx, dword ptr [esp + 4]
xor eax, eax
test edx, edx
je short loc_8070f8
cmp dword ptr [edx], 0
je short loc_8070f8
mov ecx, dword ptr [edx + 028h]
cmp ecx, -1
je short loc_8070f8
cmp ecx, dword ptr [edx + 4]
jae short loc_8070f6
lea eax, [ecx + ecx*4]
mov ecx, dword ptr [edx + 8]
lea eax, [ecx + eax*8]
ret
loc_8070f6:
xor eax, eax
loc_8070f8:
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
