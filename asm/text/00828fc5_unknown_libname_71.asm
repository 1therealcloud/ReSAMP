.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public unknown_libname_71
.text segment byte public use32 'CODE'
unknown_libname_71:
sub esp, 8
fst qword ptr [esp]
mov eax, dword ptr [esp + 4]
add esp, 8
and eax, 07FF00000h
db 0EBh,014h ; jmp 0x828fed
.text ends
end
