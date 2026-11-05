.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CTaskComplexTrackEntity__m18
.text segment byte public use32 'CODE'
CTaskComplexTrackEntity__m18:
mov edx, dword ptr [esp + 0Ch]
mov ecx, dword ptr [ecx + 8]
mov eax, dword ptr [ecx]
push edx
mov edx, dword ptr [esp + 0Ch]
push edx
mov edx, dword ptr [esp + 0Ch]
push edx
call dword ptr [eax + 018h]
test al, al
setne al
ret 0Ch
db 090h
.text ends
end
