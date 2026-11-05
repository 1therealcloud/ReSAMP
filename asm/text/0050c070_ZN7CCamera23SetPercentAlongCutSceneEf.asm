.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858c54:byte
extern unk_858c58:byte
public _ZN7CCamera23SetPercentAlongCutSceneEf
public loc_50c0a8
public loc_50c0b3
public loc_50c0c0
public loc_50c0f2
public loc_50c0fa
.text segment byte public use32 'CODE'
_ZN7CCamera23SetPercentAlongCutSceneEf:
movzx eax, byte ptr [ecx + 059h]
mov edx, eax
imul edx, edx, 0238h
add edx, ecx
cmp word ptr [edx + 0180h], 011h
jne short loc_50c0b3
fld dword ptr [esp + 4]
mov eax, dword ptr [edx + 0184h]
test eax, eax
fmul dword ptr ds:[unk_858c58]
fild dword ptr [edx + 0184h]
jge short loc_50c0a8
fadd dword ptr ds:[unk_858c54]
loc_50c0a8:
fmulp st(1), st(0)
fstp dword ptr [edx + 0204h]
ret 4
loc_50c0b3:
inc eax
and eax, 080000001h
jns short loc_50c0c0
dec eax
or eax, 0FFFFFFFEh
inc eax
loc_50c0c0:
imul eax, eax, 0238h
add eax, ecx
cmp word ptr [eax + 0180h], 011h
jne short loc_50c0fa
fld dword ptr [esp + 4]
mov ecx, dword ptr [eax + 0184h]
test ecx, ecx
fmul dword ptr ds:[unk_858c58]
fild dword ptr [eax + 0184h]
jge short loc_50c0f2
fadd dword ptr ds:[unk_858c54]
loc_50c0f2:
fmulp st(1), st(0)
fstp dword ptr [eax + 0204h]
loc_50c0fa:
ret 4
db 090h,090h,090h
.text ends
end
