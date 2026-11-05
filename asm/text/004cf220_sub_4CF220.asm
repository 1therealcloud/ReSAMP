.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_4CF220
public loc_4cf238
.text segment byte public use32 'CODE'
_sub_4CF220:
mov al, byte ptr [ecx + 4]
shr al, 1
test al, 1
mov eax, dword ptr [esp + 4]
je short loc_4cf238
mov edx, dword ptr [ecx + 8]
shl eax, 4
add eax, edx
ret 4
loc_4cf238:
lea edx, [eax + eax*4]
mov eax, dword ptr [ecx + 8]
lea eax, [eax + edx*2]
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
