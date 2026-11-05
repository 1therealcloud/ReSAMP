.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8e4904:byte
public _sub_407570
.text segment byte public use32 'CODE'
_sub_407570:
movzx eax, byte ptr [ecx + 7]
mov edx, dword ptr [ecx + 8]
lea eax, [eax + eax*2]
shl eax, 4
mov eax, dword ptr [eax + unk_8e4904]
add eax, edx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
