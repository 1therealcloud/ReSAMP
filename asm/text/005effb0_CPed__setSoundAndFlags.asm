.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _CPed__setSoundAndFlags
.text segment byte public use32 'CODE'
_CPed__setSoundAndFlags:
mov edx, dword ptr [esp + 010h]
mov eax, dword ptr [ecx + 0294h]
push edx
mov edx, dword ptr [esp + 010h]
push edx
mov edx, dword ptr [esp + 010h]
push edx
mov edx, dword ptr [esp + 010h]
add ecx, 0294h
push edx
push 035h
call dword ptr [eax + 4]
ret 010h
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
