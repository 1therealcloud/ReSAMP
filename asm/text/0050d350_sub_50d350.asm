.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_858b8c:byte
extern unk_859070:byte
extern unk_8595ec:byte
extern unk_85a994:byte
public sub_50d350
public loc_50d3d8
.text segment byte public use32 'CODE'
sub_50d350:
mov al, byte ptr [ecx + 0C7Ch]
test al, al
mov byte ptr [ecx + 0C8Ch], 1
je short loc_50d3d8
fld dword ptr [esp + 4]
fmul dword ptr ds:[unk_85a994]
fsubr dword ptr ds:[unk_859070]
fmul dword ptr ds:[unk_8595ec]
fsin
fadd dword ptr ds:[fOne]
fmul dword ptr ds:[unk_858b8c]
fld dword ptr [ecx + 0C70h]
fsub dword ptr [ecx + 0C64h]
fmul st(0), st(1)
fadd dword ptr [ecx + 0C64h]
fstp dword ptr [ecx + 0C80h]
fld dword ptr [ecx + 0C74h]
fsub dword ptr [ecx + 0C68h]
fmul st(0), st(1)
fadd dword ptr [ecx + 0C68h]
fstp dword ptr [ecx + 0C84h]
fld dword ptr [ecx + 0C78h]
fsub dword ptr [ecx + 0C6Ch]
fmul st(0), st(1)
fadd dword ptr [ecx + 0C6Ch]
fstp dword ptr [ecx + 0C88h]
fstp st(0)
ret 4
loc_50d3d8:
fld dword ptr [ecx + 0C70h]
fsub dword ptr [ecx + 0C64h]
fmul dword ptr [esp + 4]
fadd dword ptr [ecx + 0C64h]
fstp dword ptr [ecx + 0C80h]
fld dword ptr [ecx + 0C74h]
fsub dword ptr [ecx + 0C68h]
fmul dword ptr [esp + 4]
fadd dword ptr [ecx + 0C68h]
fstp dword ptr [ecx + 0C84h]
fld dword ptr [ecx + 0C78h]
fsub dword ptr [ecx + 0C6Ch]
fmul dword ptr [esp + 4]
fadd dword ptr [ecx + 0C6Ch]
fstp dword ptr [ecx + 0C88h]
ret 4
db 090h
.text ends
end
