.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public __tolower
.text segment byte public use32 'CODE'
__tolower:
mov eax, dword ptr [esp + 4]
add eax, 020h
ret
.text ends
end
