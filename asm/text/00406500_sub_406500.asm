.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_406500
public loc_406510
.text segment byte public use32 'CODE'
_sub_406500:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [eax + 4]
cmp ecx, dword ptr [eax + 8]
jne short loc_406510
or eax, 0FFFFFFFFh
ret
loc_406510:
mov eax, dword ptr [eax]
mov eax, dword ptr [eax + ecx*4]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
