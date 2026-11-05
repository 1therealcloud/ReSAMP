.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN5CFont4SizeE:byte
extern unk_c71981:byte
extern unk_c71aca:byte
extern unk_c71acc:byte
public _getCharacterWidth
public loc_71877a
public loc_7187a4
.text segment byte public use32 'CODE'
_getCharacterWidth:
mov al, byte ptr [esp + 4]
cmp al, 03Fh
jne short loc_71877a
xor al, al
loc_71877a:
cmp byte ptr ds:[unk_c71aca], 1
movsx ecx, word ptr ds:[unk_c71acc]
jne short loc_7187a4
imul ecx, ecx, 0D2h
movzx edx, al
movzx eax, byte ptr [ecx + edx*1 + _ZN5CFont4SizeE]
mov dword ptr [esp + 4], eax
fild dword ptr [esp + 4]
ret
loc_7187a4:
imul ecx, ecx, 0D2h
movzx edx, byte ptr [ecx + unk_c71981]
mov dword ptr [esp + 4], edx
fild dword ptr [esp + 4]
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
