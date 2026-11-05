.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CWorld19FindGroundZForCoordEff:near
extern _ZN8CShadows21RenderIndicatorShadowEjhP9RwTextureP7CVectorffffs:near
extern unk_858b8c:byte
extern unk_858ca0:byte
extern unk_859014:byte
public _ZN11CTheScripts22HighlightImportantAreaEjfffff
public loc_485e20
public loc_485e2c
public loc_485e49
public loc_485e55
public loc_485ea8
public loc_485eb0
.text segment byte public use32 'CODE'
_ZN11CTheScripts22HighlightImportantAreaEjfffff:
fld dword ptr [esp + 8]
sub esp, 0Ch
fcomp dword ptr [esp + 01Ch]
fnstsw ax
test ah, 041h
jne short loc_485e20
mov eax, dword ptr [esp + 014h]
fld dword ptr [esp + 01Ch]
mov dword ptr [esp + 01Ch], eax
jmp short loc_485e2c
loc_485e20:
mov ecx, dword ptr [esp + 01Ch]
fld dword ptr [esp + 014h]
mov dword ptr [esp + 01Ch], ecx
loc_485e2c:
fld dword ptr [esp + 018h]
fcomp dword ptr [esp + 020h]
fnstsw ax
test ah, 041h
jne short loc_485e49
mov edx, dword ptr [esp + 018h]
fld dword ptr [esp + 020h]
mov dword ptr [esp + 014h], edx
jmp short loc_485e55
loc_485e49:
mov eax, dword ptr [esp + 020h]
fld dword ptr [esp + 018h]
mov dword ptr [esp + 014h], eax
loc_485e55:
fld dword ptr [esp + 01Ch]
fadd st(0), st(2)
fmul dword ptr ds:[unk_858b8c]
db 0D9h,05Ch,024h,00h ; fstp dword ptr [esp]
fld dword ptr [esp + 014h]
fadd st(0), st(1)
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 4]
fstp st(0)
fstp st(0)
fld dword ptr [esp + 024h]
fcomp dword ptr ds:[unk_859014]
fnstsw ax
test ah, 041h
jp short loc_485ea8
mov ecx, dword ptr [esp + 4]
db 08Bh,054h,024h,00h ; mov edx, dword ptr [esp]
push ecx
push edx
call near ptr _ZN6CWorld19FindGroundZForCoordEff
fadd dword ptr ds:[unk_858ca0]
add esp, 8
fstp dword ptr [esp + 8]
jmp short loc_485eb0
loc_485ea8:
mov eax, dword ptr [esp + 024h]
mov dword ptr [esp + 8], eax
loc_485eb0:
fld dword ptr [esp + 4]
mov edx, dword ptr [esp + 010h]
fsub dword ptr [esp + 014h]
push 0
push ecx
fstp dword ptr [esp]
push 0
fld dword ptr [esp + 028h]
push 0
fsub dword ptr [esp + 010h]
push ecx
lea ecx, [esp + 014h]
fstp dword ptr [esp]
push ecx
push 0
push 2
push edx
call near ptr _ZN8CShadows21RenderIndicatorShadowEjhP9RwTextureP7CVectorffffs
add esp, 030h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
