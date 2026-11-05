.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_b6b9a2:byte
public _sub_4F4DF0
public loc_4f4e1e
public loc_4f4e28
.text segment byte public use32 'CODE'
_sub_4F4DF0:
mov eax, dword ptr [esp + 4]
add eax, -7
test ax, ax
jl short loc_4f4e28
db 066h,03Dh,0Ah,00h ; cmp ax, 0xa
jge short loc_4f4e28
movsx eax, ax
xor ecx, ecx
mov cx, word ptr [eax*4 + unk_b6b9a2]
test cx, cx
jle short loc_4f4e1e
dec ecx
mov word ptr [eax*4 + unk_b6b9a2], cx
ret
loc_4f4e1e:
mov word ptr [eax*4 + unk_b6b9a2], 0
loc_4f4e28:
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
