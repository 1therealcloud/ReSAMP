.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN12CBoundingBoxC2Ev
.text segment byte public use32 'CODE'
_ZN12CBoundingBoxC2Ev:
sub esp, 0Ch
mov eax, ecx
mov dword ptr [esp], 03F800000h
mov edx, dword ptr [esp]
mov dword ptr [ecx], edx
mov dword ptr [esp + 4], 03F800000h
mov edx, dword ptr [esp + 4]
mov dword ptr [ecx + 4], edx
mov dword ptr [esp + 8], 03F800000h
mov edx, dword ptr [esp + 8]
mov dword ptr [ecx + 8], edx
mov dword ptr [esp], 0BF800000h
mov edx, dword ptr [esp]
lea ecx, [eax + 0Ch]
mov dword ptr [ecx], edx
mov dword ptr [esp + 4], 0BF800000h
mov edx, dword ptr [esp + 4]
mov dword ptr [ecx + 4], edx
mov dword ptr [esp + 8], 0BF800000h
mov edx, dword ptr [esp + 8]
mov dword ptr [ecx + 8], edx
add esp, 0Ch
ret
db 0FFh,0FFh,0DFh,0DBh,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
