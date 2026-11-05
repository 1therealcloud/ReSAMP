.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __try:near
extern sub_833a20:near
extern unk_88be20:byte
public _report_failure
.text segment byte public use32 'CODE'
_report_failure:
push 8
push offset unk_88be20
call near ptr __try
and dword ptr [ebp - 4], 0
push 0
push 1
call near ptr sub_833a20
pop ecx
pop ecx
db 0EBh,07h ; jmp 0x82aac7
xor eax, eax
inc eax
ret
mov esp, dword ptr [ebp - 018h]
.text ends
end
