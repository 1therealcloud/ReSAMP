.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8a5b14:byte
extern unk_8a5b15:byte
extern unk_8a5b17:byte
extern unk_8a5b18:byte
extern unk_8ccc88:byte
public sub_50cde0
public loc_50ce40
public loc_50ce5b
public loc_50ce78
.text segment byte public use32 'CODE'
sub_50cde0:
mov edx, dword ptr [esp + 4]
mov byte ptr ds:[unk_8a5b15], 0
fld dword ptr [edx + 04Ch]
fld dword ptr [edx + 048h]
fld dword ptr [edx + 044h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld dword ptr ds:[unk_8ccc88]
fmul dword ptr ds:[unk_8ccc88]
fcompp
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 5
fstp st(0)
jp short loc_50ce40
mov dword ptr ds:[unk_8a5b18], 03F800000h
mov byte ptr ds:[unk_8a5b14], 1
mov byte ptr ds:[unk_8a5b17], 0
mov byte ptr ds:[unk_8a5b15], 0
jmp short loc_50ce5b
loc_50ce40:
mov al, 1
mov dword ptr ds:[unk_8a5b18], 03C23D70Bh
mov byte ptr ds:[unk_8a5b14], al
mov byte ptr ds:[unk_8a5b17], al
mov byte ptr ds:[unk_8a5b15], al
loc_50ce5b:
mov edx, dword ptr [edx + 04C8h]
test edx, edx
je short loc_50ce78
mov eax, dword ptr [ecx + 0C48h]
mov dword ptr [ecx + eax*4 + 0C4Ch], edx
inc dword ptr [ecx + 0C48h]
loc_50ce78:
ret 4
db 090h,090h,090h,090h,090h
.text ends
end
