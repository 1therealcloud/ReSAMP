.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern fOne:byte
extern unk_858b8c:byte
extern unk_858fc4:byte
public _CameraUpdateZShiftScale
public loc_7ee23c
public loc_7ee242
.text segment byte public use32 'CODE'
_CameraUpdateZShiftScale:
sub esp, 8
mov eax, dword ptr ds:[_RwEngineInstance]
fld dword ptr [eax + 018h]
fstp dword ptr [esp + 4]
fld dword ptr [eax + 01Ch]
mov eax, dword ptr [esp + 0Ch]
mov ecx, dword ptr [eax + 014h]
db 0D9h,05Ch,024h,00h ; fstp dword ptr [esp]
fld dword ptr [eax + 084h]
sub ecx, 2
je short loc_7ee23c
fdivr dword ptr ds:[fOne]
fld dword ptr [eax + 080h]
fdivr dword ptr ds:[fOne]
jmp short loc_7ee242
loc_7ee23c:
fld dword ptr [eax + 080h]
loc_7ee242:
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fsub dword ptr [esp + 4]
fmul dword ptr ds:[unk_858fc4]
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fsub st(0), st(1)
db 0D9h,05Ch,024h,00h ; fstp dword ptr [esp]
fadd dword ptr [esp + 4]
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fsub st(0), st(1)
fld st(3)
fsub st(0), st(3)
fdivp st(1), st(0)
fst dword ptr [eax + 08Ch]
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fadd st(0), st(2)
fxch st(3)
fadd st(0), st(4)
fmul st(0), st(1)
fsubp st(3), st(0)
fxch st(2)
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [eax + 090h]
fstp st(1)
fstp st(0)
fstp st(0)
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
