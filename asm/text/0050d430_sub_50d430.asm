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
public sub_50d430
public loc_50d4b8
.text segment byte public use32 'CODE'
sub_50d430:
mov al, byte ptr [ecx + 0CDCh]
test al, al
mov byte ptr [ecx + 0CECh], 1
je short loc_50d4b8
fld dword ptr [esp + 4]
fmul dword ptr ds:[unk_85a994]
fsubr dword ptr ds:[unk_859070]
fmul dword ptr ds:[unk_8595ec]
fsin
fadd dword ptr ds:[fOne]
fmul dword ptr ds:[unk_858b8c]
fld dword ptr [ecx + 0CD0h]
fsub dword ptr [ecx + 0CC4h]
fmul st(0), st(1)
fadd dword ptr [ecx + 0CC4h]
fstp dword ptr [ecx + 0CE0h]
fld dword ptr [ecx + 0CD4h]
fsub dword ptr [ecx + 0CC8h]
fmul st(0), st(1)
fadd dword ptr [ecx + 0CC8h]
fstp dword ptr [ecx + 0CE4h]
fld dword ptr [ecx + 0CD8h]
fsub dword ptr [ecx + 0CCCh]
fmul st(0), st(1)
fadd dword ptr [ecx + 0CCCh]
fstp dword ptr [ecx + 0CE8h]
fstp st(0)
ret 4
loc_50d4b8:
fld dword ptr [ecx + 0CD0h]
fsub dword ptr [ecx + 0CC4h]
fmul dword ptr [esp + 4]
fadd dword ptr [ecx + 0CC4h]
fstp dword ptr [ecx + 0CE0h]
fld dword ptr [ecx + 0CD4h]
fsub dword ptr [ecx + 0CC8h]
fmul dword ptr [esp + 4]
fadd dword ptr [ecx + 0CC8h]
fstp dword ptr [ecx + 0CE4h]
fld dword ptr [ecx + 0CD8h]
fsub dword ptr [ecx + 0CCCh]
fmul dword ptr [esp + 4]
fadd dword ptr [ecx + 0CCCh]
fstp dword ptr [ecx + 0CE8h]
ret 4
db 090h
.text ends
end
