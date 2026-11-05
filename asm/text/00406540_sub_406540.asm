.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_406540
public loc_406554
.text segment byte public use32 'CODE'
_sub_406540:
mov ecx, dword ptr [esp + 4]
mov eax, dword ptr [ecx + 4]
cmp eax, dword ptr [ecx + 8]
je short loc_406554
inc eax
cdq
idiv dword ptr [ecx + 0Ch]
mov dword ptr [ecx + 4], edx
loc_406554:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
