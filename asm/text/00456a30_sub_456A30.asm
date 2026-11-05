.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_9788da:byte
public _sub_456A30
public loc_456a58
.text segment byte public use32 'CODE'
_sub_456A30:
mov edx, dword ptr [esp + 4]
mov eax, edx
shl eax, 5
lea eax, [eax + unk_9788da]
xor ecx, ecx
mov cx, word ptr [eax]
db 066h,081h,0F9h,0FEh,0FFh ; cmp cx, 0xfffe
jae short loc_456a58
inc ecx
mov word ptr [eax], cx
movzx eax, cx
shl eax, 010h
or eax, edx
ret
loc_456a58:
mov word ptr [eax], 1
movzx eax, word ptr [eax]
shl eax, 010h
or eax, edx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
