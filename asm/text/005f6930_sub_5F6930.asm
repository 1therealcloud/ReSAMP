.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_86c6bc:byte
public _sub_5F6930
.text segment byte public use32 'CODE'
_sub_5F6930:
mov edx, ecx
push edi
xor eax, eax
lea edi, [edx + 4]
mov ecx, 8
rep stosd
mov eax, dword ptr ds:[unk_86c6bc]
mov dword ptr [edx + 024h], eax
mov eax, edx
pop edi
ret
db 090h,090h,090h,090h,090h
.text ends
end
