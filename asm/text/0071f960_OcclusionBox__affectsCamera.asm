.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858b8c:byte
extern unk_858c84:byte
extern unk_859f80:byte
extern unk_b6f02c:byte
extern unk_b6f03c:byte
public OcclusionBox__affectsCamera
public loc_71f99c
public loc_71f9e7
public loc_71f9ec
public loc_71fa34
.text segment byte public use32 'CODE'
OcclusionBox__affectsCamera:
sub esp, 010h
movsx eax, word ptr [ecx + 6]
movsx edx, word ptr [ecx + 8]
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
db 089h,054h,024h,00h ; mov dword ptr [esp], edx
fmul dword ptr ds:[unk_858c84]
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
fmul dword ptr ds:[unk_858c84]
db 0D9h,05Ch,024h,00h ; fstp dword ptr [esp]
db 0D8h,054h,024h,00h ; fcom dword ptr [esp]
fnstsw ax
test ah, 041h
je short loc_71f99c
fstp st(0)
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
loc_71f99c:
movsx eax, word ptr [ecx]
movsx edx, word ptr [ecx + 2]
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
movsx eax, word ptr [ecx + 4]
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
db 089h,054h,024h,00h ; mov dword ptr [esp], edx
fmul dword ptr ds:[unk_858c84]
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
mov eax, dword ptr ds:[unk_b6f03c]
test eax, eax
fmul dword ptr ds:[unk_858c84]
fstp dword ptr [esp + 8]
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
fmul dword ptr ds:[unk_858c84]
fstp dword ptr [esp + 0Ch]
je short loc_71f9e7
add eax, 030h
jmp short loc_71f9ec
loc_71f9e7:
mov eax, offset unk_b6f02c
loc_71f9ec:
fsubr dword ptr [eax]
fld dword ptr [eax + 4]
fsub dword ptr [esp + 8]
fld dword ptr [eax + 8]
fsub dword ptr [esp + 0Ch]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fsqrt
fstp st(3)
fstp st(0)
fstp st(0)
fxch st(1)
fmul dword ptr ds:[unk_858b8c]
fsubp st(1), st(0)
fcomp dword ptr ds:[unk_859f80]
fnstsw ax
test ah, 5
jp short loc_71fa34
mov eax, 1
add esp, 010h
ret
loc_71fa34:
xor eax, eax
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
