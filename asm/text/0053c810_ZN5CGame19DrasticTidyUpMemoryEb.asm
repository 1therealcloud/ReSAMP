.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7305e0:near
extern sub_730740:near
public _ZN5CGame19DrasticTidyUpMemoryEb
.text segment byte public use32 'CODE'
_ZN5CGame19DrasticTidyUpMemoryEb:
push 064h
call near ptr sub_7305e0
add esp, 4
mov dword ptr [esp + 4], 0C8h
jmp near ptr sub_730740
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
