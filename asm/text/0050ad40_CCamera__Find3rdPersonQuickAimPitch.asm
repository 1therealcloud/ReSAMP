.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN5CDraw15ms_fAspectRatioE:byte
extern fOne:byte
extern unk_858b8c:byte
extern unk_8595ec:byte
extern unk_b6ec10:byte
public CCamera__Find3rdPersonQuickAimPitch
.text segment byte public use32 'CODE'
CCamera__Find3rdPersonQuickAimPitch:
movzx eax, byte ptr [ecx + 059h]
imul eax, eax, 0238h
fld dword ptr [eax + ecx*1 + 0228h]
fmul dword ptr ds:[unk_858b8c]
add eax, ecx
fmul dword ptr ds:[unk_8595ec]
fptan
fstp st(0)
fld dword ptr ds:[unk_858b8c]
fsub dword ptr ds:[unk_b6ec10]
db 0DCh,0C0h ; fadd st(0), st(0)
fmulp st(1), st(0)
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[_ZN5CDraw15ms_fAspectRatioE]
fmulp st(1), st(0)
fld1
fpatan
fadd dword ptr [eax + 0220h]
fchs
ret
db 090h,090h
.text ends
end
