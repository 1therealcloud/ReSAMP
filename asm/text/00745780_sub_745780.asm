.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aUnknownvendr_0:byte
extern unk_8d623c:byte
extern unk_8d6240:byte
public _sub_745780
.text segment byte public use32 'CODE'
_sub_745780:
push ebx
xor eax, eax
cpuid
mov dword ptr ds:[aUnknownvendr_0], ebx
mov dword ptr ds:[unk_8d623c], edx
mov dword ptr ds:[unk_8d6240], ecx
mov eax, offset aUnknownvendr_0
pop ebx
ret
db 090h,090h
.text ends
end
