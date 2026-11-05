.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _Z14AsciiToGxtCharPKcPc
public loc_718610
public loc_71861e
.text segment byte public use32 'CODE'
_Z14AsciiToGxtCharPKcPc:
mov ecx, dword ptr [esp + 4]
mov al, byte ptr [ecx]
test al, al
je short loc_71861e
mov edx, dword ptr [esp + 8]
mov edi, edi
loc_718610:
mov byte ptr [edx], al
mov al, byte ptr [ecx + 1]
inc edx
inc ecx
test al, al
jne short loc_718610
mov byte ptr [edx], al
ret
loc_71861e:
mov eax, dword ptr [esp + 8]
mov byte ptr [eax], 0
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
