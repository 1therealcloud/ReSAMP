.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c87b18:byte
public _sub_72F570
.text segment byte public use32 'CODE'
_sub_72F570:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr ds:[unk_c87b18]
mov eax, dword ptr [ecx + eax*4]
ret
db 090h,090h
.text ends
end
