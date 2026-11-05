.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_70CDE0
.text segment byte public use32 'CODE'
_sub_70CDE0:
mov ecx, dword ptr [esp + 8]
mov eax, dword ptr [esp + 4]
lea edx, [ecx + 1]
push esi
lea esi, [ecx + 3]
mov word ptr [eax + 2], dx
lea edx, [ecx + 2]
mov word ptr [eax + 6], si
mov word ptr [eax], cx
mov word ptr [eax + 4], dx
mov word ptr [eax + 8], cx
mov word ptr [eax + 0Ah], dx
pop esi
ret
db 090h,090h,090h,090h,090h
.text ends
end
