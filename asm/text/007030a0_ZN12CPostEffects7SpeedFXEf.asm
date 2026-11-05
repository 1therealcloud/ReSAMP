.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern FX_SPEED_VARS:byte
extern _ZN12CPostEffects14m_SpeedFXAlphaE:byte
extern _ZN12CPostEffects18pRasterFrontBufferE:byte
extern _ZN12CPostEffects28ImmediateModeRenderStatesSetEv:near
extern _ZN12CPostEffects30ImmediateModeRenderStatesStoreEv:near
extern _ZN12CPostEffects32ImmediateModeRenderStatesReStoreEv:near
extern _ZN12CPostEffects8DrawQuadEffffhhhhP8RwRaster:near
extern _rand:near
extern unk_858c7c:byte
extern unk_859ce0:byte
extern unk_86c340:byte
extern unk_8d5194:byte
extern unk_8d5198:byte
extern unk_8d519c:byte
extern unk_8d51f0:byte
extern unk_b6f081:byte
extern unk_b6f1c4:byte
extern unk_c17044:byte
extern unk_c17048:byte
extern unk_c40164:byte
extern unk_c40168:byte
extern unk_c4016c:byte
extern unk_c40170:byte
extern unk_c401ec:byte
extern unk_c401f0:byte
extern unk_c40208:byte
extern unk_c4020c:byte
extern unk_c40224:byte
extern unk_c40228:byte
extern unk_c40240:byte
extern unk_c40244:byte
public _ZN12CPostEffects7SpeedFXEf
public loc_7030c9
public loc_7030d0
public loc_7030f0
public loc_70310b
public loc_703128
public loc_703134
public loc_703145
public loc_7031e6
public loc_703250
public loc_7032a8
public loc_7032fc
public loc_703444
public loc_70349f
.text segment byte public use32 'CODE'
_ZN12CPostEffects7SpeedFXEf:
sub esp, 03Ch
movzx eax, byte ptr ds:[unk_b6f081]
imul eax, eax, 0238h
mov eax, dword ptr [eax + unk_b6f1c4]
push ebx
push esi
xor bl, bl
cmp eax, 1
push edi
mov byte ptr [esp + 0Fh], 0
jne short loc_7030c9
mov byte ptr [esp + 0Fh], al
loc_7030c9:
cmp eax, 2
jne short loc_7030d0
mov bl, 1
loc_7030d0:
push ebp
xor ebp, ebp
xor edi, edi
xor esi, esi
mov dword ptr [esp + 044h], ebp
mov dword ptr [esp + 048h], esi
mov ecx, 6
mov edx, offset unk_8d51f0
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_7030f0:
fld dword ptr [esp + 050h]
fcomp dword ptr [edx]
fnstsw ax
test ah, 1
je short loc_70310b
sub edx, 010h
dec ecx
cmp edx, offset FX_SPEED_VARS
jge short loc_7030f0
jmp short loc_703128
loc_70310b:
shl ecx, 4
mov ebp, dword ptr [ecx + unk_8d5198]
mov esi, dword ptr [ecx + unk_8d519c]
mov edi, dword ptr [ecx + unk_8d5194]
mov dword ptr [esp + 044h], ebp
mov dword ptr [esp + 048h], esi
loc_703128:
mov al, byte ptr [esp + 013h]
test al, al
jne short loc_703134
test bl, bl
je short loc_703145
loc_703134:
mov eax, ebp
cdq
sub eax, edx
sar eax, 1
xor esi, esi
mov dword ptr [esp + 044h], eax
mov dword ptr [esp + 048h], esi
loc_703145:
test edi, edi
pop ebp
jle near ptr loc_70349f
call near ptr _ZN12CPostEffects30ImmediateModeRenderStatesStoreEv
call near ptr _ZN12CPostEffects28ImmediateModeRenderStatesSetEv
test esi, esi
mov dword ptr [esp + 01Ch], 0
mov dword ptr [esp + 018h], 0
mov dword ptr [esp + 020h], 0
mov dword ptr [esp + 034h], 0
jle short loc_7031e6
fild dword ptr [esp + 044h]
fmul dword ptr ds:[unk_859ce0]
fld dword ptr ds:[unk_c4016c]
fmul st(0), st(1)
fstp dword ptr [esp + 03Ch]
fld dword ptr ds:[unk_c40170]
fmul st(0), st(1)
fstp dword ptr [esp + 038h]
fstp st(0)
call near ptr _rand
mov dword ptr [esp + 044h], eax
fild dword ptr [esp + 044h]
fmul dword ptr ds:[unk_858c7c]
fmul dword ptr [esp + 03Ch]
fstp dword ptr [esp + 01Ch]
call near ptr _rand
mov ecx, dword ptr [esp + 01Ch]
mov dword ptr [esp + 044h], eax
fild dword ptr [esp + 044h]
mov dword ptr [esp + 020h], ecx
fmul dword ptr ds:[unk_858c7c]
fmul dword ptr [esp + 038h]
fstp dword ptr [esp + 018h]
mov edx, dword ptr [esp + 018h]
mov dword ptr [esp + 034h], edx
loc_7031e6:
test edi, edi
fild dword ptr [esp + 040h]
fld dword ptr ds:[unk_c4016c]
fmul st(0), st(1)
fmul dword ptr ds:[unk_86c340]
fstp dword ptr [esp + 010h]
mov eax, dword ptr [esp + 010h]
fmul dword ptr ds:[unk_c40170]
mov dword ptr [esp + 038h], eax
mov dword ptr [esp + 044h], eax
fmul dword ptr ds:[unk_86c340]
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 014h]
fchs
mov edx, ecx
fst dword ptr [esp + 03Ch]
mov dword ptr [esp + 024h], ecx
fstp dword ptr [esp + 040h]
mov dword ptr [esp + 028h], edx
fld dword ptr [esp + 014h]
fchs
fst dword ptr [esp + 02Ch]
fstp dword ptr [esp + 030h]
jle near ptr loc_703444
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_703250:
mov al, byte ptr [esp + 0Fh]
test al, al
je short loc_7032a8
mov dword ptr [esp + 01Ch], 0
mov dword ptr [esp + 020h], 0
mov dword ptr [esp + 018h], 0
mov dword ptr [esp + 034h], 0
mov dword ptr [esp + 024h], 0
mov dword ptr [esp + 03Ch], 0
mov dword ptr [esp + 028h], 0
mov dword ptr [esp + 040h], 0
mov dword ptr [esp + 02Ch], 0
mov dword ptr [esp + 030h], 0
loc_7032a8:
test bl, bl
je short loc_7032fc
mov dword ptr [esp + 01Ch], 0
mov dword ptr [esp + 020h], 0
mov dword ptr [esp + 018h], 0
mov dword ptr [esp + 034h], 0
mov dword ptr [esp + 038h], 0
mov dword ptr [esp + 024h], 0
mov dword ptr [esp + 028h], 0
mov dword ptr [esp + 02Ch], 0
mov dword ptr [esp + 044h], 0
mov dword ptr [esp + 030h], 0
loc_7032fc:
fld dword ptr ds:[unk_c40164]
mov ecx, dword ptr ds:[_ZN12CPostEffects18pRasterFrontBufferE]
fadd dword ptr [esp + 038h]
xor edx, edx
mov dl, byte ptr ds:[_ZN12CPostEffects14m_SpeedFXAlphaE]
push ecx
fadd dword ptr [esp + 020h]
fstp dword ptr ds:[unk_c401ec]
fld dword ptr ds:[unk_c40168]
fadd dword ptr [esp + 028h]
push edx
push 0FFh
push 0FFh
fadd dword ptr [esp + 028h]
push 0FFh
sub esp, 8
fstp dword ptr ds:[unk_c401f0]
fld dword ptr ds:[unk_c4016c]
fadd dword ptr [esp + 058h]
fsub dword ptr [esp + 03Ch]
fstp dword ptr ds:[unk_c40208]
fld dword ptr ds:[unk_c40168]
fadd dword ptr [esp + 044h]
fadd dword ptr [esp + 034h]
fstp dword ptr ds:[unk_c4020c]
fld dword ptr ds:[unk_c40164]
fadd dword ptr [esp + 060h]
fadd dword ptr [esp + 038h]
fstp dword ptr ds:[unk_c40224]
fld dword ptr ds:[unk_c40170]
fadd dword ptr [esp + 04Ch]
fsub dword ptr [esp + 03Ch]
fstp dword ptr ds:[unk_c40228]
fld dword ptr ds:[unk_c4016c]
fadd dword ptr [esp + 05Ch]
fsub dword ptr [esp + 03Ch]
fstp dword ptr ds:[unk_c40240]
fld dword ptr ds:[unk_c40170]
fadd dword ptr [esp + 048h]
fsub dword ptr [esp + 050h]
fstp dword ptr ds:[unk_c40244]
fild dword ptr ds:[unk_c17048]
fstp dword ptr [esp + 4]
fild dword ptr ds:[unk_c17044]
fstp dword ptr [esp]
push 0
push 0
call near ptr _ZN12CPostEffects8DrawQuadEffffhhhhP8RwRaster
fld dword ptr [esp + 05Ch]
fadd dword ptr [esp + 034h]
add esp, 024h
dec edi
fstp dword ptr [esp + 038h]
fld dword ptr [esp + 024h]
fadd dword ptr [esp + 014h]
fstp dword ptr [esp + 024h]
fld dword ptr [esp + 03Ch]
fsub dword ptr [esp + 010h]
fstp dword ptr [esp + 03Ch]
fld dword ptr [esp + 028h]
fadd dword ptr [esp + 014h]
fstp dword ptr [esp + 028h]
fld dword ptr [esp + 040h]
fsub dword ptr [esp + 010h]
fstp dword ptr [esp + 040h]
fld dword ptr [esp + 02Ch]
fsub dword ptr [esp + 014h]
fstp dword ptr [esp + 02Ch]
fld dword ptr [esp + 044h]
fadd dword ptr [esp + 010h]
fstp dword ptr [esp + 044h]
fld dword ptr [esp + 030h]
fsub dword ptr [esp + 014h]
fstp dword ptr [esp + 030h]
jne near ptr loc_703250
loc_703444:
pop edi
pop esi
mov dword ptr ds:[unk_c401ec], 0
mov dword ptr ds:[unk_c401f0], 0
mov dword ptr ds:[unk_c40208], 03F800000h
mov dword ptr ds:[unk_c4020c], 0
mov dword ptr ds:[unk_c40224], 0
mov dword ptr ds:[unk_c40228], 03F800000h
mov dword ptr ds:[unk_c40240], 03F800000h
mov dword ptr ds:[unk_c40244], 03F800000h
pop ebx
add esp, 03Ch
jmp near ptr _ZN12CPostEffects32ImmediateModeRenderStatesReStoreEv
loc_70349f:
pop edi
pop esi
pop ebx
add esp, 03Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
