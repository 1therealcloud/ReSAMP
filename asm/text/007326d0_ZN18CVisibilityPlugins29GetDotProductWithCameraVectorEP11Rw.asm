.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN18CVisibilityPlugins14ms_pCameraPosnE:byte
extern fZero:byte
extern unk_858c84:byte
extern unk_858fa0:byte
public _ZN18CVisibilityPlugins29GetDotProductWithCameraVectorEP11RwMatrixTagS1_j
public loc_732722
public loc_732741
public loc_732747
public loc_73274e
public loc_732778
public loc_73277e
public loc_732780
public loc_7327ab
public loc_7327cb
public loc_7327cf
public loc_7327ef
public loc_732811
public loc_732813
.text segment byte public use32 'CODE'
_ZN18CVisibilityPlugins29GetDotProductWithCameraVectorEP11RwMatrixTagS1_j:
sub esp, 0Ch
mov eax, dword ptr [esp + 010h]
fld dword ptr [eax + 030h]
mov ecx, dword ptr ds:[_ZN18CVisibilityPlugins14ms_pCameraPosnE]
fsub dword ptr [ecx]
db 0D9h,05Ch,024h,00h ; fstp dword ptr [esp]
fld dword ptr [eax + 034h]
fsub dword ptr [ecx + 4]
fstp dword ptr [esp + 4]
fld dword ptr [eax + 038h]
mov eax, dword ptr [esp + 014h]
fsub dword ptr [ecx + 8]
mov ecx, dword ptr [esp + 018h]
test cl, 030h
fstp dword ptr [esp + 8]
je short loc_732722
fld dword ptr [eax + 014h]
fmul dword ptr [esp + 4]
fld dword ptr [eax + 010h]
db 0D8h,04Ch,024h,00h ; fmul dword ptr [esp]
faddp st(1), st(0)
fld dword ptr [eax + 018h]
fmul dword ptr [esp + 8]
faddp st(1), st(0)
jmp short loc_732747
loc_732722:
test cl, 0Ch
je short loc_732741
fld dword ptr [eax + 4]
fmul dword ptr [esp + 4]
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fmul dword ptr [eax]
faddp st(1), st(0)
fld dword ptr [eax + 8]
fmul dword ptr [esp + 8]
faddp st(1), st(0)
jmp short loc_732747
loc_732741:
fld dword ptr ds:[fZero]
loc_732747:
test cl, 024h
je short loc_73274e
fchs
loc_73274e:
test ch, ch
jns short loc_732780
test ch, 3
fld dword ptr [eax + 024h]
fmul dword ptr [esp + 4]
fld dword ptr [eax + 020h]
db 0D8h,04Ch,024h,00h ; fmul dword ptr [esp]
faddp st(1), st(0)
fld dword ptr [eax + 028h]
fmul dword ptr [esp + 8]
faddp st(1), st(0)
je short loc_732778
fmul dword ptr ds:[unk_858c84]
jmp short loc_73277e
loc_732778:
fmul dword ptr ds:[unk_858fa0]
loc_73277e:
faddp st(1), st(0)
loc_732780:
test ch, 3
je near ptr loc_732813
test ch, 1
je short loc_7327ab
fld dword ptr [eax + 014h]
fmul dword ptr [esp + 4]
fld dword ptr [eax + 010h]
db 0D8h,04Ch,024h,00h ; fmul dword ptr [esp]
faddp st(1), st(0)
fld dword ptr [eax + 018h]
fmul dword ptr [esp + 8]
faddp st(1), st(0)
fchs
jmp short loc_7327cf
loc_7327ab:
test ch, 2
je short loc_7327cb
fld dword ptr [eax + 014h]
fmul dword ptr [esp + 4]
fld dword ptr [eax + 010h]
db 0D8h,04Ch,024h,00h ; fmul dword ptr [esp]
faddp st(1), st(0)
fld dword ptr [eax + 018h]
fmul dword ptr [esp + 8]
faddp st(1), st(0)
jmp short loc_7327cf
loc_7327cb:
fld dword ptr [esp + 010h]
loc_7327cf:
fld st(1)
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_7327ef
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_7327ef
fld st(0)
faddp st(2), st(0)
loc_7327ef:
fld st(1)
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_732811
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_732811
faddp st(1), st(0)
add esp, 0Ch
ret
loc_732811:
fstp st(0)
loc_732813:
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
