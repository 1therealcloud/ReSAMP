.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwV3dNormalize:near
extern _Z11RwV3dLengthPK5RwV3d:near
extern _ZN10FxSystem_c11AddParticleEP5RwV3dS1_fP11FxPrtMult_cfffh:near
extern _ZN11FxPrtMult_cC2Efffffff:near
extern _ZN4Fx_c9AddSparksER7CVectorS1_fiS0_hff:near
extern __ftol2:near
extern _rand:near
extern fOne:byte
extern g_blendDistInv_:byte
extern g_fx:byte
extern pSmokeII_3_expandFx:byte
extern unk_858628:byte
extern unk_858b14:byte
extern unk_858b8c:byte
extern unk_858c24:byte
extern unk_858c7c:byte
extern unk_858fcc:byte
extern unk_866e64:byte
extern unk_8d0a10:byte
extern unk_8d0a14:byte
extern unk_8d0a18:byte
public sub_59de40
public loc_59e029
public loc_59e033
public loc_59e064
public loc_59e1e0
.text segment byte public use32 'CODE'
sub_59de40:
sub esp, 058h
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 068h]
fld dword ptr [esi + 040h]
mov eax, dword ptr [esi + 048h]
fld dword ptr [esi + 044h]
lea ebx, [esi + 040h]
mov dword ptr [esp + 014h], eax
fld st(1)
mov eax, dword ptr [esp + 070h]
fmul dword ptr [eax]
push edi
mov ebp, ecx
fld st(1)
fmul dword ptr [eax + 4]
faddp st(1), st(0)
fld dword ptr [esp + 018h]
fmul dword ptr [eax + 8]
faddp st(1), st(0)
fmul dword ptr ds:[unk_8d0a18]
db 0DCh,0C0h ; fadd st(0), st(0)
fst dword ptr [esp + 06Ch]
fmul dword ptr [eax]
fsubr st(0), st(2)
fstp dword ptr [esp + 010h]
fld dword ptr [esp + 06Ch]
fmul dword ptr [eax + 4]
fsubr st(0), st(1)
fstp dword ptr [esp + 014h]
fstp st(0)
fstp st(0)
fld dword ptr [esp + 06Ch]
fmul dword ptr [eax + 8]
fsubr dword ptr [esp + 018h]
fstp dword ptr [esp + 018h]
call near ptr _rand
mov dword ptr [esp + 06Ch], eax
fild dword ptr [esp + 06Ch]
fmul dword ptr ds:[unk_858c7c]
db 0DCh,0C0h ; fadd st(0), st(0)
fsub dword ptr ds:[fOne]
fstp dword ptr [esp + 01Ch]
call near ptr _rand
mov dword ptr [esp + 06Ch], eax
fild dword ptr [esp + 06Ch]
fmul dword ptr ds:[unk_858c7c]
db 0DCh,0C0h ; fadd st(0), st(0)
fsub dword ptr ds:[fOne]
fstp dword ptr [esp + 020h]
call near ptr _rand
mov dword ptr [esp + 06Ch], eax
fild dword ptr [esp + 06Ch]
lea ecx, [esp + 01Ch]
push ecx
lea edx, [esp + 020h]
fmul dword ptr ds:[unk_858c7c]
push edx
db 0DCh,0C0h ; fadd st(0), st(0)
fsub dword ptr ds:[fOne]
fstp dword ptr [esp + 02Ch]
call near ptr _RwV3dNormalize
fstp st(0)
fld dword ptr ds:[unk_8d0a14]
fmul dword ptr [esp + 078h]
fld dword ptr [esp + 024h]
lea eax, [esp + 018h]
fmul st(0), st(1)
push eax
fstp dword ptr [esp + 028h]
fld dword ptr [esp + 02Ch]
fmul st(0), st(1)
fstp dword ptr [esp + 02Ch]
fmul dword ptr [esp + 030h]
fstp dword ptr [esp + 030h]
call near ptr _Z11RwV3dLengthPK5RwV3d
fstp dword ptr [esp + 078h]
fld dword ptr [esp + 028h]
lea ecx, [esp + 01Ch]
fadd dword ptr [esp + 01Ch]
push ecx
lea edx, [esp + 020h]
push edx
fstp dword ptr [esp + 024h]
fld dword ptr [esp + 034h]
fadd dword ptr [esp + 028h]
fstp dword ptr [esp + 028h]
fld dword ptr [esp + 038h]
fadd dword ptr [esp + 02Ch]
fstp dword ptr [esp + 02Ch]
call near ptr _RwV3dNormalize
fstp st(0)
fld dword ptr [esp + 080h]
add esp, 014h
fmul dword ptr [esp + 010h]
mov dword ptr [esi + 060h], 0
fstp dword ptr [esp + 010h]
fld dword ptr [esp + 06Ch]
fmul dword ptr [esp + 014h]
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 06Ch]
fmul dword ptr [esp + 018h]
fstp dword ptr [esp + 018h]
fld dword ptr ds:[unk_8d0a10]
fmul dword ptr [esp + 010h]
fstp dword ptr [ebx]
fld dword ptr ds:[unk_8d0a10]
fmul dword ptr [esp + 014h]
fstp dword ptr [esi + 044h]
fld dword ptr ds:[unk_8d0a10]
fmul dword ptr [esp + 018h]
fstp dword ptr [esi + 048h]
fld dword ptr [esp + 078h]
fadd dword ptr [esi + 05Ch]
fstp dword ptr [esi + 038h]
fld dword ptr [esp + 06Ch]
fcomp dword ptr ds:[g_blendDistInv_]
fnstsw ax
test ah, 5
jp short loc_59e029
mov byte ptr [esi + 04Ch], 1
cmp byte ptr [ebp], 0
je short loc_59e033
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 06Ch], eax
fild dword ptr [esp + 06Ch]
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_866e64]
call near ptr __ftol2
mov ecx, 020h
sub ecx, eax
mov dword ptr [esi + 070h], ecx
loc_59e029:
cmp byte ptr [ebp], 0
jne near ptr loc_59e1e0
loc_59e033:
push 03E19999Ah
push 0
push 03E99999Ah
push 03DCCCCCDh
push 03F800000h
push 03F800000h
push 03F800000h
lea ecx, [esp + 068h]
call near ptr _ZN11FxPrtMult_cC2Efffffff
add esi, 030h
mov edi, 4
loc_59e064:
mov edx, esi
mov eax, dword ptr [edx]
mov ecx, dword ptr [edx + 4]
mov edx, dword ptr [edx + 8]
mov dword ptr [esp + 028h], eax
mov dword ptr [esp + 02Ch], ecx
mov dword ptr [esp + 030h], edx
call near ptr _rand
mov dword ptr [esp + 06Ch], eax
fild dword ptr [esp + 06Ch]
fmul dword ptr ds:[unk_858c7c]
fadd dword ptr [esp + 028h]
fsub dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 028h]
call near ptr _rand
mov dword ptr [esp + 06Ch], eax
fild dword ptr [esp + 06Ch]
fmul dword ptr ds:[unk_858c7c]
fadd dword ptr [esp + 02Ch]
fsub dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 02Ch]
call near ptr _rand
mov dword ptr [esp + 06Ch], eax
fild dword ptr [esp + 06Ch]
fmul dword ptr ds:[unk_858c7c]
fmul dword ptr ds:[unk_858c24]
fsub dword ptr ds:[unk_858fcc]
fstp dword ptr [esp + 034h]
call near ptr _rand
mov dword ptr [esp + 06Ch], eax
fild dword ptr [esp + 06Ch]
push 0
push 03F19999Ah
push 03F99999Ah
fmul dword ptr ds:[unk_858c7c]
push 0BF800000h
lea eax, [esp + 05Ch]
push eax
fmul dword ptr ds:[unk_858c24]
push 0
lea ecx, [esp + 04Ch]
fsub dword ptr ds:[unk_858fcc]
push ecx
mov ecx, dword ptr ds:[pSmokeII_3_expandFx]
lea edx, [esp + 044h]
fstp dword ptr [esp + 054h]
push edx
mov dword ptr [esp + 05Ch], 0
call near ptr _ZN10FxSystem_c11AddParticleEP5RwV3dS1_fP11FxPrtMult_cfffh
dec edi
jne near ptr loc_59e064
mov al, byte ptr [ebp + 2]
test al, al
je near ptr loc_59e1e0
push ebx
call near ptr _Z11RwV3dLengthPK5RwV3d
fmul dword ptr ds:[unk_858628]
mov eax, dword ptr [esi]
mov ecx, dword ptr [esi + 4]
mov edx, dword ptr [esi + 8]
add esp, 4
push 03F800000h
push 03ECCCCCDh
mov dword ptr [esp + 048h], eax
push 1
mov dword ptr [esp + 050h], ecx
sub esp, 0Ch
mov dword ptr [esp + 040h], 0
mov ecx, dword ptr [esp + 040h]
mov dword ptr [esp + 060h], edx
mov eax, esp
mov dword ptr [eax], ecx
mov dword ptr [esp + 044h], 0
mov edx, dword ptr [esp + 044h]
mov dword ptr [esp + 048h], 0
mov ecx, dword ptr [esp + 048h]
mov dword ptr [eax + 4], edx
mov dword ptr [esp + 04Ch], 0
mov dword ptr [esp + 050h], 0
mov dword ptr [esp + 054h], 03F800000h
mov dword ptr [eax + 8], ecx
call near ptr __ftol2
push eax
push 040000000h
lea edx, [esp + 054h]
push edx
lea eax, [esp + 064h]
push eax
mov ecx, offset g_fx
call near ptr _ZN4Fx_c9AddSparksER7CVectorS1_fiS0_hff
loc_59e1e0:
pop edi
pop esi
pop ebp
pop ebx
add esp, 058h
ret 010h
db 090h,090h,090h,090h,090h,090h
.text ends
end
