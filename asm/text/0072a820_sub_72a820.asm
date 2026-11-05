.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10FxSystem_c11AddParticleEP5RwV3dS1_fP11FxPrtMult_cfffh:near
extern _ZN11FxPrtMult_cC2Efffffff:near
extern _ZN8CWeather7WindDirE:byte
extern _rand:near
extern g_blendDist_:byte
extern pSand2Fx:byte
extern unk_85862c:byte
extern unk_858a10:byte
extern unk_858c7c:byte
extern unk_858ca0:byte
extern unk_858f48:byte
extern unk_858fe8:byte
extern unk_b6f02c:byte
extern unk_b6f03c:byte
extern unk_b6f9ac:byte
extern unk_b6f9b0:byte
extern windVelocY:byte
extern windVelocZ:byte
public sub_72a820
public loc_72a85a
public loc_72a85f
.text segment byte public use32 'CODE'
sub_72a820:
sub esp, 044h
push 03E4CCCCDh
push 0
push 03F800000h
push 03E800000h
push 03F0CCCCDh
push 03F266666h
push 03F2B851Fh
lea ecx, [esp + 044h]
call near ptr _ZN11FxPrtMult_cC2Efffffff
mov eax, dword ptr ds:[unk_b6f03c]
test eax, eax
je short loc_72a85a
add eax, 030h
jmp short loc_72a85f
loc_72a85a:
mov eax, offset unk_b6f02c
loc_72a85f:
mov ecx, dword ptr [eax]
fld dword ptr ds:[unk_b6f9ac]
fmul dword ptr ds:[unk_85862c]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 010h], ecx
fadd dword ptr [esp + 010h]
mov dword ptr [esp + 014h], edx
mov dword ptr [esp + 0Ch], eax
fstp dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 010h]
fld dword ptr ds:[unk_b6f9b0]
mov dword ptr [esp + 4], ecx
fmul dword ptr ds:[unk_85862c]
fadd dword ptr [esp + 014h]
fstp dword ptr [esp + 014h]
mov edx, dword ptr [esp + 014h]
mov dword ptr [esp + 8], edx
call near ptr _rand
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
fmul dword ptr ds:[unk_858c7c]
fmul dword ptr ds:[unk_858a10]
fadd dword ptr [esp + 4]
fsub dword ptr ds:[g_blendDist_]
fstp dword ptr [esp + 4]
call near ptr _rand
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
fmul dword ptr ds:[unk_858c7c]
fmul dword ptr ds:[unk_858a10]
fadd dword ptr [esp + 8]
fsub dword ptr ds:[g_blendDist_]
fstp dword ptr [esp + 8]
call near ptr _rand
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
push 0
push 03F19999Ah
push 03F99999Ah
fmul dword ptr ds:[unk_858c7c]
push 0BF800000h
fmul dword ptr ds:[unk_858f48]
fadd dword ptr [esp + 01Ch]
fsub dword ptr ds:[unk_858ca0]
fstp dword ptr [esp + 01Ch]
fld dword ptr ds:[_ZN8CWeather7WindDirE]
fmul dword ptr ds:[unk_858fe8]
fstp dword ptr [esp + 020h]
mov eax, dword ptr [esp + 020h]
fld dword ptr ds:[windVelocY]
mov dword ptr [esp + 02Ch], eax
fmul dword ptr ds:[unk_858fe8]
lea eax, [esp + 038h]
push eax
push 0
fstp dword ptr [esp + 02Ch]
fld dword ptr ds:[windVelocZ]
mov ecx, dword ptr [esp + 02Ch]
fmul dword ptr ds:[unk_858fe8]
mov dword ptr [esp + 038h], ecx
lea ecx, [esp + 034h]
push ecx
mov ecx, dword ptr ds:[pSand2Fx]
fstp dword ptr [esp + 034h]
mov edx, dword ptr [esp + 034h]
mov dword ptr [esp + 040h], edx
lea edx, [esp + 020h]
push edx
call near ptr _ZN10FxSystem_c11AddParticleEP5RwV3dS1_fP11FxPrtMult_cfffh
add esp, 044h
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
