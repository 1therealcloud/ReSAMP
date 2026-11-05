.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_423F80
public loc_423f9b
public loc_423fac
.text segment byte public use32 'CODE'
_sub_423F80:
mov eax, dword ptr [esp + 4]
mov al, byte ptr [eax + 0428h]
test al, 1
je short loc_423f9b
mov ecx, dword ptr [esp + 8]
mov dword ptr [ecx], 2
mov al, 1
ret
loc_423f9b:
test al, 8
je short loc_423fac
mov edx, dword ptr [esp + 8]
mov dword ptr [edx], 3
mov al, 1
ret
loc_423fac:
mov eax, dword ptr [esp + 8]
mov dword ptr [eax], 1
mov al, 1
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
