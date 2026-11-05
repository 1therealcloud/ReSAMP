.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public __isnan
public loc_824e8b
public loc_824e90
public loc_824e94
.text segment byte public use32 'CODE'
__isnan:
mov eax, dword ptr [esp + 0Ah]
mov ecx, 07FF8h
and eax, ecx
cmp ax, 07FF0h
jne short loc_824e8b
test dword ptr [esp + 8], 07FFFFh
jne short loc_824e90
cmp dword ptr [esp + 4], 0
jne short loc_824e90
loc_824e8b:
cmp ax, cx
jne short loc_824e94
loc_824e90:
xor eax, eax
inc eax
ret
loc_824e94:
xor eax, eax
ret
.text ends
end
