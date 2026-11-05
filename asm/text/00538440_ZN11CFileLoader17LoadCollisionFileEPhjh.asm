.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo12GetModelInfoEPKcii:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN11CFileLoader18LoadCollisionModelEPhR9CColModelPKc:near
extern _ZN11CFileLoader22LoadCollisionModelVer2EPhjR9CColModelPKc:near
extern _ZN11CFileLoader22LoadCollisionModelVer3EPhjR9CColModelPKc:near
extern _ZN11CFileLoader22LoadCollisionModelVer4EPhjR9CColModelPKc:near
extern _ZN14CBaseModelInfo11SetColModelEP9CColModelb:near
extern _ZN7CKeyGen15GetUppercaseKeyEPKc:near
extern _ZN9CColModelC2Ev:near
extern _ZN9CColModelnwEj:near
extern _ZN9CColStore11ms_pColPoolE:byte
extern _ZN9CPlantMgr30SetPlantFriendlyFlagInAtomicMIEP16CAtomicModelInfo:near
extern _eh_handler_538440:near
public _ZN11CFileLoader17LoadCollisionFileEPhjh
public loc_538470
public loc_5384ad
public loc_5384b7
public loc_5384c1
public loc_5384d4
public loc_538506
public loc_53851e
public loc_538536
public loc_53853f
public loc_538549
public loc_538550
public loc_538569
public loc_5385a6
public loc_5385a8
public loc_5385bc
public loc_5385cc
public loc_5385dd
public loc_5385f3
public loc_538609
public loc_53861d
public def_5385C5
public loc_53863b
public loc_53865d
public jpt_5385C5
.text segment byte public use32 'CODE'
_ZN11CFileLoader17LoadCollisionFileEPhjh:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_538440
push eax
mov eax, dword ptr [esp + 014h]
mov dword ptr fs:[0], esp
sub esp, 028h
push ebx
push ebp
push esi
xor ebx, ebx
cmp eax, 8
push edi
db 0Fh,086h,0F2h,01h,00h,00h ; jbe 0x53865d
mov ebp, dword ptr [esp + 048h]
nop
loc_538470:
mov edx, dword ptr [esp + 04Ch]
mov eax, dword ptr [ebp]
mov ecx, dword ptr [ebp + 4]
sub edx, 8
add ebp, 8
cmp eax, 0344C4F43h
mov dword ptr [esp + 01Ch], ecx
mov dword ptr [esp + 04Ch], edx
ja short loc_5384c1
je short loc_5384b7
cmp eax, 0324C4F43h
je short loc_5384ad
cmp eax, 0334C4F43h
db 0Fh,085h,0BAh,01h,00h,00h ; jne 0x53865d
mov dword ptr [esp + 010h], 2
jmp short loc_5384d4
loc_5384ad:
mov dword ptr [esp + 010h], 1
jmp short loc_5384d4
loc_5384b7:
mov dword ptr [esp + 010h], 3
jmp short loc_5384d4
loc_5384c1:
cmp eax, 04C4C4F43h
db 0Fh,085h,091h,01h,00h,00h ; jne 0x53865d
mov dword ptr [esp + 010h], 0
loc_5384d4:
mov edx, dword ptr [esp + 04Ch]
mov esi, ebp
mov ecx, 5
lea edi, [esp + 020h]
rep movsd
add ebp, 016h
movsw
movzx eax, word ptr [ebp]
sub edx, 018h
add ebp, 2
cmp eax, 04E20h
mov dword ptr [esp + 04Ch], edx
jge short loc_538506
mov ebx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
loc_538506:
test ebx, ebx
je short loc_53851e
mov esi, dword ptr [ebx + 4]
lea edx, [esp + 020h]
push edx
call near ptr _ZN7CKeyGen15GetUppercaseKeyEPKc
add esp, 4
cmp esi, eax
je short loc_538569
loc_53851e:
movzx eax, byte ptr [esp + 050h]
mov esi, dword ptr ds:[_ZN9CColStore11ms_pColPoolE]
mov edx, dword ptr [esi + 4]
cmp byte ptr [edx + eax*1], 0
jns short loc_538536
xor ecx, ecx
jmp short loc_53853f
loc_538536:
mov edi, dword ptr [esi]
mov ecx, eax
imul ecx, ecx, 02Ch
add ecx, edi
loc_53853f:
cmp byte ptr [edx + eax*1], 0
jns short loc_538549
xor eax, eax
jmp short loc_538550
loc_538549:
mov edx, dword ptr [esi]
imul eax, eax, 02Ch
add eax, edx
loc_538550:
movsx ecx, word ptr [ecx + 024h]
movsx edx, word ptr [eax + 022h]
push ecx
push edx
lea eax, [esp + 028h]
push eax
call near ptr _ZN10CModelInfo12GetModelInfoEPKcii
add esp, 0Ch
mov ebx, eax
loc_538569:
test ebx, ebx
db 0Fh,084h,0CAh,00h,00h,00h ; je 0x53863b
mov cl, byte ptr [ebx + 012h]
shr cl, 7
test cl, 1
db 0Fh,084h,0BBh,00h,00h,00h ; je 0x53863b
mov esi, dword ptr [ebx + 014h]
test esi, esi
jne short loc_5385bc
push 030h
call near ptr _ZN9CColModelnwEj
add esp, 4
mov dword ptr [esp + 014h], eax
test eax, eax
mov dword ptr [esp + 040h], esi
je short loc_5385a6
mov ecx, eax
call near ptr _ZN9CColModelC2Ev
jmp short loc_5385a8
loc_5385a6:
xor eax, eax
loc_5385a8:
push 1
push eax
mov ecx, ebx
mov dword ptr [esp + 048h], 0FFFFFFFFh
mov esi, eax
call near ptr _ZN14CBaseModelInfo11SetColModelEP9CColModelb
loc_5385bc:
mov eax, dword ptr [esp + 010h]
cmp eax, 3
db 077h,05Bh ; ja 0x538620
db 0FFh,024h,085h,074h,086h,053h,00h ; jmp dword ptr [eax*4 + 0x538674]
loc_5385cc:
lea edx, [esp + 020h]
push edx
push esi
push ebp
call near ptr _ZN11CFileLoader18LoadCollisionModelEPhR9CColModelPKc
add esp, 0Ch
jmp short def_5385C5
loc_5385dd:
mov ecx, dword ptr [esp + 01Ch]
lea eax, [esp + 020h]
push eax
push esi
add ecx, -018h
push ecx
push ebp
call near ptr _ZN11CFileLoader22LoadCollisionModelVer2EPhjR9CColModelPKc
jmp short loc_53861d
loc_5385f3:
mov eax, dword ptr [esp + 01Ch]
lea edx, [esp + 020h]
push edx
push esi
add eax, -018h
push eax
push ebp
call near ptr _ZN11CFileLoader22LoadCollisionModelVer3EPhjR9CColModelPKc
jmp short loc_53861d
loc_538609:
mov edx, dword ptr [esp + 01Ch]
lea ecx, [esp + 020h]
push ecx
push esi
add edx, -018h
push edx
push ebp
call near ptr _ZN11CFileLoader22LoadCollisionModelVer4EPhjR9CColModelPKc
loc_53861d:
add esp, 010h
def_5385C5:
mov al, byte ptr [esp + 050h]
mov byte ptr [esi + 028h], al
mov edx, dword ptr [ebx]
mov ecx, ebx
call dword ptr [edx + 010h]
cmp al, 1
jne short loc_53863b
push ebx
call near ptr _ZN9CPlantMgr30SetPlantFriendlyFlagInAtomicMIEP16CAtomicModelInfo
add esp, 4
loc_53863b:
mov eax, dword ptr [esp + 01Ch]
mov ecx, 018h
sub ecx, eax
lea ebp, [eax + ebp*1 - 018h]
mov eax, dword ptr [esp + 04Ch]
add eax, ecx
cmp eax, 8
mov dword ptr [esp + 04Ch], eax
db 0Fh,087h,013h,0FEh,0FFh,0FFh ; ja 0x538470
loc_53865d:
mov ecx, dword ptr [esp + 038h]
pop edi
pop esi
pop ebp
mov al, 1
pop ebx
mov dword ptr fs:[0], ecx
add esp, 034h
ret
db 08Bh,0FFh
jpt_5385C5:
dd offset loc_5385cc
db 0DDh,085h,053h,00h,0F3h,085h,053h,00h,09h,086h,053h,00h,090h,090h,090h,090h
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
