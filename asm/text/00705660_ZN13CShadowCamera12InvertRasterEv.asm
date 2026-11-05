.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _im2DRenderPrimitive:near
extern fOne:byte
public _ZN13CShadowCamera12InvertRasterEv
.text segment byte public use32 'CODE'
_ZN13CShadowCamera12InvertRasterEv:
sub esp, 074h
mov eax, dword ptr [ecx]
mov ecx, dword ptr [eax + 060h]
fild dword ptr [ecx + 0Ch]
push 0
fild dword ptr [ecx + 010h]
push 6
fld dword ptr [eax + 080h]
mov eax, dword ptr ds:[_RwEngineInstance]
fdivr dword ptr ds:[fOne]
mov dword ptr [esp + 0Ch], 0
mov dword ptr [esp + 010h], 0
mov ecx, dword ptr [eax + 018h]
mov dword ptr [esp + 014h], ecx
or ecx, 0FFFFFFFFh
mov dword ptr [esp + 01Ch], ecx
mov dword ptr [esp + 028h], 0
fst dword ptr [esp + 018h]
fst dword ptr [esp + 8]
fld st(1)
fstp dword ptr [esp + 02Ch]
mov edx, dword ptr [eax + 018h]
mov dword ptr [esp + 030h], edx
fst dword ptr [esp + 034h]
mov dword ptr [esp + 038h], ecx
fld st(2)
mov dword ptr [esp + 048h], 0
fstp dword ptr [esp + 044h]
mov edx, dword ptr [eax + 018h]
mov dword ptr [esp + 04Ch], edx
fstp dword ptr [esp + 050h]
mov dword ptr [esp + 054h], ecx
fxch st(1)
fstp dword ptr [esp + 060h]
fstp dword ptr [esp + 064h]
mov edx, dword ptr [eax + 018h]
mov dword ptr [esp + 068h], edx
mov edx, dword ptr [esp + 8]
mov dword ptr [esp + 06Ch], edx
mov dword ptr [esp + 070h], ecx
call dword ptr [eax + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 0
push 1
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 1
push 0Ch
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 0Ah
push 0Ah
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 1
push 0Bh
call dword ptr [eax + 020h]
push 4
lea ecx, [esp + 030h]
push ecx
push 4
call near ptr _im2DRenderPrimitive
mov edx, dword ptr ds:[_RwEngineInstance]
push 1
push 6
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 5
push 0Ah
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
add esp, 044h
push 6
push 0Bh
call dword ptr [ecx + 020h]
add esp, 07Ch
ret
.text ends
end
