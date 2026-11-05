.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_8273f2
.text segment byte public use32 'CODE'
sub_8273f2:
inc edx
db 0EBh,0A8h ; jmp 0x82739d
mov edi, dword ptr [ebp + 0Ch]
mov esi, dword ptr [ebp + 8]
.text ends
end
