.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public __rwSListDestroyEndEntries
.text segment byte public use32 'CODE'
__rwSListDestroyEndEntries:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [esp + 8]
sub dword ptr [eax + 4], ecx
ret
db 090h,090h,090h,090h
.text ends
end
