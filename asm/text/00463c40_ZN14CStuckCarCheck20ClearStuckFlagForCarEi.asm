.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN14CStuckCarCheck20ClearStuckFlagForCarEi
public loc_463c4c
public loc_463c54
.text segment byte public use32 'CODE'
_ZN14CStuckCarCheck20ClearStuckFlagForCarEi:
mov edx, dword ptr [esp + 4]
mov eax, 010h
lea esp, [esp]
loc_463c4c:
cmp dword ptr [ecx], edx
jne short loc_463c54
mov byte ptr [ecx + 01Ch], 0
loc_463c54:
add ecx, 024h
dec eax
jne short loc_463c4c
ret 4
db 0F9h,0F9h,0FFh,0ECh,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
db 090h,090h,090h
.text ends
end
