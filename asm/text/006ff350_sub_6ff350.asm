.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z25RpGeometryForAllMaterialsP10RpGeometryPFP10RpMaterialS2_PvES3_:near
extern __ftol2:near
extern sub_6fe220:near
extern unk_859600:byte
extern unk_86be90:byte
extern unk_8725a8:byte
extern unk_8725ac:byte
public sub_6ff350
public loc_6ff3e4
public loc_6ff40b
.text segment byte public use32 'CODE'
sub_6ff350:
mov ecx, dword ptr [esp + 8]
fld dword ptr [ecx]
push esi
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [esi + 4]
fsub dword ptr [eax + 040h]
add eax, 040h
fld dword ptr [ecx + 4]
fsub dword ptr [eax + 4]
fld dword ptr [ecx + 8]
fsub dword ptr [eax + 8]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fstp dword ptr [esp + 8]
fstp st(0)
fstp st(0)
fstp st(0)
fld dword ptr [esp + 8]
fcomp dword ptr ds:[unk_8725ac]
fnstsw ax
test ah, 041h
je short loc_6ff40b
fld dword ptr [esp + 8]
fcomp dword ptr ds:[unk_859600]
fnstsw ax
test ah, 1
jne short loc_6ff3e4
fld dword ptr ds:[unk_8725ac]
fsub dword ptr [esp + 8]
fmul dword ptr ds:[unk_8725a8]
fmul dword ptr ds:[unk_86be90]
call near ptr __ftol2
mov ecx, dword ptr [esi + 018h]
movzx eax, al
push eax
push offset sub_6fe220
push ecx
call near ptr _Z25RpGeometryForAllMaterialsP10RpGeometryPFP10RpMaterialS2_PvES3_
push esi
call dword ptr [esi + 048h]
add esp, 010h
mov eax, esi
pop esi
ret
loc_6ff3e4:
mov edx, dword ptr ds:[_RwEngineInstance]
push 064h
push 01Eh
call dword ptr [edx + 020h]
mov eax, dword ptr [esi + 018h]
push 0FFh
push offset sub_6fe220
push eax
call near ptr _Z25RpGeometryForAllMaterialsP10RpGeometryPFP10RpMaterialS2_PvES3_
push esi
call dword ptr [esi + 048h]
add esp, 018h
loc_6ff40b:
mov eax, esi
pop esi
ret
db 090h
.text ends
end
