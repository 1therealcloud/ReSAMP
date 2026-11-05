.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN5CFont20ProcessCurrentStringEhffPt:near
public _ZN5CFont22ProcessStringToDisplayEffPt
.text segment byte public use32 'CODE'
_ZN5CFont22ProcessStringToDisplayEffPt:
mov eax, dword ptr [esp + 0Ch]
mov ecx, dword ptr [esp + 8]
mov edx, dword ptr [esp + 4]
push eax
push ecx
push edx
push 1
call near ptr _ZN5CFont20ProcessCurrentStringEhffPt
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
