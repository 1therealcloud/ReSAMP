.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_611F20
public loc_611f3f
public loc_611f4e
public loc_611f5b
public loc_611f73
public loc_611f80
public loc_611f99
public loc_611fa8
public loc_611fb2
.text segment byte public use32 'CODE'
_sub_611F20:
mov eax, dword ptr [esp + 4]
xor edx, edx
cmp eax, -1
jne short loc_611f5b
mov eax, dword ptr [esp + 8]
cmp eax, -1
jne short loc_611f3f
mov edx, 5
lea eax, [ecx + edx*8]
ret 8
loc_611f3f:
test eax, eax
jne short loc_611f4e
mov edx, 3
lea eax, [ecx + edx*8]
ret 8
loc_611f4e:
cmp eax, 1
jne short loc_611fb2
xor edx, edx
lea eax, [ecx + edx*8]
ret 8
loc_611f5b:
test eax, eax
jne short loc_611f80
mov eax, dword ptr [esp + 8]
cmp eax, -1
jne short loc_611f73
mov edx, 6
lea eax, [ecx + edx*8]
ret 8
loc_611f73:
cmp eax, 1
jne short loc_611fb2
mov edx, eax
lea eax, [ecx + edx*8]
ret 8
loc_611f80:
cmp eax, 1
jne short loc_611fb2
mov eax, dword ptr [esp + 8]
cmp eax, -1
jne short loc_611f99
mov edx, 7
lea eax, [ecx + edx*8]
ret 8
loc_611f99:
test eax, eax
jne short loc_611fa8
mov edx, 4
lea eax, [ecx + edx*8]
ret 8
loc_611fa8:
cmp eax, 1
jne short loc_611fb2
mov edx, 2
loc_611fb2:
lea eax, [ecx + edx*8]
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
