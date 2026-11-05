.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10FxSystem_c11AddParticleEP5RwV3dS1_fP11FxPrtMult_cfffh:near
extern _ZN11FxPrtMult_cC2Efffffff:near
extern _ZN14SurfaceInfos_c16ProducesFootDustEj:near
extern _ZN7CEntity13GetIsOnScreenEv:near
extern _rand:near
extern g_surfaceInfos:byte
extern pSmokeII_3_expandFx:byte
extern unk_858628:byte
extern unk_858b1c:byte
extern unk_858c24:byte
extern unk_858c7c:byte
extern unk_858cc4:byte
extern unk_858fcc:byte
extern unk_b6f02c:byte
extern unk_b6f03c:byte
extern unk_b72c70:byte
public sub_5e37c0
public loc_5e37e3
public loc_5e37e8
public loc_5e3860
public loc_5e3948
public loc_5e394f
.text segment byte public use32 'CODE'
sub_5e37c0:
sub esp, 038h
push edi
mov ecx, esi
mov edi, eax
call near ptr _ZN7CEntity13GetIsOnScreenEv
test al, al
je near ptr loc_5e394f
mov eax, dword ptr ds:[unk_b6f03c]
test eax, eax
je short loc_5e37e3
add eax, 030h
jmp short loc_5e37e8
loc_5e37e3:
mov eax, offset unk_b6f02c
loc_5e37e8:
fld dword ptr [ebx]
fsub dword ptr [eax]
fld dword ptr [ebx + 4]
fsub dword ptr [eax + 4]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fcomp dword ptr ds:[unk_858628]
fnstsw ax
fstp st(0)
test ah, 041h
fstp st(0)
je near ptr loc_5e394f
push 03E19999Ah
push 0
push 03E19999Ah
push 03DCCCCCDh
push 03F800000h
push 03F800000h
push 03F800000h
lea ecx, [esp + 03Ch]
call near ptr _ZN11FxPrtMult_cC2Efffffff
movzx eax, byte ptr [esi + 0BAh]
push eax
mov ecx, offset g_surfaceInfos
call near ptr _ZN14SurfaceInfos_c16ProducesFootDustEj
test al, al
je near ptr loc_5e394f
test edi, edi
jle near ptr loc_5e394f
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_5e3860:
mov ecx, ebx
mov edx, dword ptr [ecx]
mov eax, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
mov dword ptr [esp + 8], edx
mov dword ptr [esp + 0Ch], eax
mov dword ptr [esp + 010h], ecx
call near ptr _rand
mov dword ptr [esp + 4], eax
fild dword ptr [esp + 4]
fmul dword ptr ds:[unk_858c7c]
fmul dword ptr ds:[unk_858cc4]
fadd dword ptr [esp + 8]
fsub dword ptr ds:[unk_858b1c]
fstp dword ptr [esp + 8]
call near ptr _rand
mov dword ptr [esp + 4], eax
fild dword ptr [esp + 4]
fmul dword ptr ds:[unk_858c7c]
fmul dword ptr ds:[unk_858cc4]
fadd dword ptr [esp + 0Ch]
fsub dword ptr ds:[unk_858b1c]
fstp dword ptr [esp + 0Ch]
call near ptr _rand
mov dword ptr [esp + 4], eax
fild dword ptr [esp + 4]
fmul dword ptr ds:[unk_858c7c]
fmul dword ptr ds:[unk_858c24]
fsub dword ptr ds:[unk_858fcc]
fstp dword ptr [esp + 014h]
call near ptr _rand
mov dword ptr [esp + 4], eax
fild dword ptr [esp + 4]
mov al, byte ptr ds:[unk_b72c70]
test al, al
mov dword ptr [esp + 01Ch], 0
fmul dword ptr ds:[unk_858c7c]
fmul dword ptr ds:[unk_858c24]
fsub dword ptr ds:[unk_858fcc]
fstp dword ptr [esp + 018h]
jne short loc_5e3948
push 0
push 03F19999Ah
push 03F99999Ah
push 0BF800000h
lea edx, [esp + 030h]
push edx
push 0
lea eax, [esp + 02Ch]
push eax
lea ecx, [esp + 024h]
push ecx
mov ecx, dword ptr ds:[pSmokeII_3_expandFx]
call near ptr _ZN10FxSystem_c11AddParticleEP5RwV3dS1_fP11FxPrtMult_cfffh
loc_5e3948:
dec edi
jne near ptr loc_5e3860
loc_5e394f:
pop edi
add esp, 038h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
