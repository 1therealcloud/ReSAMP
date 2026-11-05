.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ??0CAnimBlendSequence@@QAE@XZ
.text segment byte public use32 'CODE'
??0CAnimBlendSequence@@QAE@XZ:
mov eax, ecx
xor ecx, ecx
mov word ptr [eax + 4], cx
mov word ptr [eax + 6], cx
mov dword ptr [eax + 8], ecx
mov word ptr [eax], 0FFFFh
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
