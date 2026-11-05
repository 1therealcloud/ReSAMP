.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CWorld19FindGroundZForCoordEff:near
extern _ZN8CShadows21RenderIndicatorShadowEjhP9RwTextureP7CVectorffffs:near
extern unk_858b8c:byte
extern unk_859014:byte
public _ZN11CTheScripts28HighlightImportantAngledAreaEjfffffffff
public loc_485f5c
public loc_485f6d
public loc_485f6f
public loc_485f86
public loc_485f9d
public loc_485fce
public loc_485fdf
public loc_485fe1
public loc_485ff6
public loc_48600d
public loc_48603e
public loc_48604f
public loc_486051
public loc_486066
public loc_48607d
public loc_4860ca
public loc_4860d2
.text segment byte public use32 'CODE'
_ZN11CTheScripts28HighlightImportantAngledAreaEjfffffffff:
sub esp, 020h
fld dword ptr [esp + 028h]
fadd dword ptr [esp + 030h]
fmul dword ptr ds:[unk_858b8c]
fst dword ptr [esp + 010h]
fld dword ptr [esp + 02Ch]
fadd dword ptr [esp + 034h]
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 0Ch]
mov eax, dword ptr [esp + 0Ch]
fst dword ptr [esp + 8]
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
fstp dword ptr [esp + 4]
fld dword ptr [esp + 0Ch]
fld dword ptr [esp + 030h]
fadd dword ptr [esp + 038h]
fmul dword ptr ds:[unk_858b8c]
fld dword ptr [esp + 034h]
fadd dword ptr [esp + 03Ch]
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 030h]
fcom dword ptr [esp + 010h]
fnstsw ax
test ah, 5
jp short loc_485f5c
fstp dword ptr [esp + 8]
jmp short loc_485f6f
loc_485f5c:
fcom dword ptr [esp + 010h]
fnstsw ax
test ah, 041h
jne short loc_485f6d
fstp dword ptr [esp + 4]
jmp short loc_485f6f
loc_485f6d:
fstp st(0)
loc_485f6f:
fld dword ptr [esp + 030h]
fcomp dword ptr [esp + 0Ch]
fnstsw ax
test ah, 5
jp short loc_485f86
fstp st(0)
fld dword ptr [esp + 030h]
jmp short loc_485f9d
loc_485f86:
fld dword ptr [esp + 030h]
fcomp dword ptr [esp + 0Ch]
fnstsw ax
test ah, 041h
jne short loc_485f9d
mov ecx, dword ptr [esp + 030h]
db 089h,04Ch,024h,00h ; mov dword ptr [esp], ecx
loc_485f9d:
fld dword ptr [esp + 038h]
fadd dword ptr [esp + 040h]
fmul dword ptr ds:[unk_858b8c]
fld dword ptr [esp + 03Ch]
fadd dword ptr [esp + 044h]
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 030h]
fcom dword ptr [esp + 8]
fnstsw ax
test ah, 5
jp short loc_485fce
fstp dword ptr [esp + 8]
jmp short loc_485fe1
loc_485fce:
fcom dword ptr [esp + 4]
fnstsw ax
test ah, 041h
jne short loc_485fdf
fstp dword ptr [esp + 4]
jmp short loc_485fe1
loc_485fdf:
fstp st(0)
loc_485fe1:
fld dword ptr [esp + 030h]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_485ff6
fstp st(0)
fld dword ptr [esp + 030h]
jmp short loc_48600d
loc_485ff6:
fld dword ptr [esp + 030h]
db 0D8h,05Ch,024h,00h ; fcomp dword ptr [esp]
fnstsw ax
test ah, 041h
jne short loc_48600d
mov edx, dword ptr [esp + 030h]
db 089h,054h,024h,00h ; mov dword ptr [esp], edx
loc_48600d:
fld dword ptr [esp + 028h]
fadd dword ptr [esp + 040h]
fmul dword ptr ds:[unk_858b8c]
fld dword ptr [esp + 02Ch]
fadd dword ptr [esp + 044h]
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 030h]
fcom dword ptr [esp + 8]
fnstsw ax
test ah, 5
jp short loc_48603e
fstp dword ptr [esp + 8]
jmp short loc_486051
loc_48603e:
fcom dword ptr [esp + 4]
fnstsw ax
test ah, 041h
jne short loc_48604f
fstp dword ptr [esp + 4]
jmp short loc_486051
loc_48604f:
fstp st(0)
loc_486051:
fld dword ptr [esp + 030h]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_486066
fstp st(0)
fld dword ptr [esp + 030h]
jmp short loc_48607d
loc_486066:
fld dword ptr [esp + 030h]
db 0D8h,05Ch,024h,00h ; fcomp dword ptr [esp]
fnstsw ax
test ah, 041h
jne short loc_48607d
mov eax, dword ptr [esp + 030h]
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
loc_48607d:
fld dword ptr [esp + 4]
fadd dword ptr [esp + 8]
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 014h]
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fadd st(0), st(1)
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 018h]
fstp st(0)
fld dword ptr [esp + 048h]
fcomp dword ptr ds:[unk_859014]
fnstsw ax
test ah, 041h
jp short loc_4860ca
mov ecx, dword ptr [esp + 018h]
mov edx, dword ptr [esp + 014h]
push ecx
push edx
call near ptr _ZN6CWorld19FindGroundZForCoordEff
fstp dword ptr [esp + 024h]
add esp, 8
jmp short loc_4860d2
loc_4860ca:
mov eax, dword ptr [esp + 048h]
mov dword ptr [esp + 01Ch], eax
loc_4860d2:
fld dword ptr [esp + 018h]
mov edx, dword ptr [esp + 024h]
db 0D8h,064h,024h,00h ; fsub dword ptr [esp]
push 0
push ecx
fstp dword ptr [esp]
push 0
fld dword ptr [esp + 010h]
push 0
fsub dword ptr [esp + 024h]
push ecx
lea ecx, [esp + 028h]
fstp dword ptr [esp]
push ecx
push 0
push 2
push edx
call near ptr _ZN8CShadows21RenderIndicatorShadowEjhP9RwTextureP7CVectorffffs
add esp, 044h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
