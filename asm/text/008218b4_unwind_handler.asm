.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public __unwind_handler
public loc_8218d5
.text segment byte public use32 'CODE'
__unwind_handler:
mov ecx, dword ptr [esp + 4]
test dword ptr [ecx + 4], 6
mov eax, 1
je short loc_8218d5
mov eax, dword ptr [esp + 8]
mov edx, dword ptr [esp + 010h]
mov dword ptr [edx], eax
mov eax, 3
loc_8218d5:
ret
.text ends
end
