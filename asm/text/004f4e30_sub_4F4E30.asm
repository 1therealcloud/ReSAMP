.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_b6b9a0:byte
public _sub_4F4E30
public loc_4f4e56
.text segment byte public use32 'CODE'
_sub_4F4E30:
mov eax, dword ptr [esp + 4]
add eax, -7
test ax, ax
jl short loc_4f4e56
db 066h,03Dh,0Ah,00h ; cmp ax, 0xa
jge short loc_4f4e56
movsx eax, ax
mov cx, word ptr [eax*4 + unk_b6b9a0]
cmp cx, word ptr [esp + 8]
sete al
ret
loc_4f4e56:
xor al, al
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
