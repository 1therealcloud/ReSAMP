.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN7CWanted18NumOfHelisRequiredEv
public loc_561fa6
public loc_561fa9
public loc_561fbe
.text segment byte public use32 'CODE'
_ZN7CWanted18NumOfHelisRequiredEv:
test byte ptr [ecx + 01Eh], 7
je short loc_561fa9
loc_561fa6:
xor eax, eax
ret
loc_561fa9:
mov eax, dword ptr [ecx + 02Ch]
cmp eax, 3
je short loc_561fbe
jle short loc_561fa6
cmp eax, 6
jg short loc_561fa6
mov eax, 2
ret
loc_561fbe:
mov eax, 1
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
