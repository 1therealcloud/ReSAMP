.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?Error@CCompiler@D3DXShader@@IAAJPAVCNode@2@IPBDZZ:near
extern aInternalErrorU:byte
public ?GetTypeFlags@CCompiler@D3DXShader@@IAEIPAVCNode@2@PAK@Z
public loc_7742b8
public loc_7742f2
public loc_7742f8
public loc_774304
public loc_77431c
public loc_774323
public loc_774328
public loc_77432f
public loc_774336
public loc_77433d
public loc_774344
public loc_77434b
public loc_774350
public loc_77435d
public loc_774362
public loc_77437e
public loc_774389
public loc_77438c
public loc_7743aa
public loc_7743bd
public loc_7743c0
public loc_7743c6
.text segment byte public use32 'CODE'
?GetTypeFlags@CCompiler@D3DXShader@@IAEIPAVCNode@2@PAK@Z:
push ebp
mov ebp, esp
push ecx
push esi
mov esi, dword ptr [ebp + 8]
push edi
xor edi, edi
cmp esi, edi
mov dword ptr [ebp - 4], ecx
jne short loc_7742b8
xor eax, eax
db 0E9h,08h,01h,00h,00h ; jmp 0x7743c0
loc_7742b8:
mov eax, dword ptr [esi + 4]
push ebx
xor ebx, ebx
dec eax
db 0Fh,084h,0C4h,00h,00h,00h ; je 0x774389
sub eax, 4
db 0Fh,084h,0B0h,00h,00h,00h ; je 0x77437e
dec eax
dec eax
db 0Fh,084h,087h,00h,00h,00h ; je 0x77435d
dec eax
je short loc_774304
dec eax
dec eax
je short loc_7742f2
push offset aInternalErrorU
push edi
push edi
push ecx
call near ptr ?Error@CCompiler@D3DXShader@@IAAJPAVCNode@2@IPBDZZ
add esp, 010h
db 0E9h,0CBh,00h,00h,00h ; jmp 0x7743bd
loc_7742f2:
push dword ptr [ebp + 0Ch]
push dword ptr [esi + 020h]
loc_7742f8:
call near ptr ?GetTypeFlags@CCompiler@D3DXShader@@IAEIPAVCNode@2@PAK@Z
mov ebx, eax
db 0E9h,0B9h,00h,00h,00h ; jmp 0x7743bd
loc_774304:
mov ebx, dword ptr [esi + 01Ch]
imul ebx, dword ptr [esi + 018h]
mov esi, dword ptr [esi + 014h]
xor eax, eax
cmp esi, 0Ch
db 077h,03Bh ; ja 0x774350
db 0FFh,024h,0B5h ; jmp dword ptr [esi*4 + 0x7743c6]
dd offset loc_7743c6
loc_77431c:
mov eax, 02000017h
jmp short loc_774350
loc_774323:
push 2
pop eax
jmp short loc_774350
loc_774328:
mov eax, 02000002h
jmp short loc_774350
loc_77432f:
mov eax, 04000002h
jmp short loc_774350
loc_774336:
mov eax, 08000002h
jmp short loc_774350
loc_77433d:
mov eax, 02000000h
jmp short loc_774350
loc_774344:
mov eax, 04000000h
jmp short loc_774350
loc_77434b:
mov eax, 08000000h
loc_774350:
cmp ebx, edi
jbe short loc_7743bd
mov edi, dword ptr [ebp + 0Ch]
mov ecx, ebx
rep stosd
jmp short loc_7743bd
loc_77435d:
cmp dword ptr [esi + 014h], edi
jbe short loc_7743bd
loc_774362:
mov eax, dword ptr [ebp + 0Ch]
mov ecx, dword ptr [ebp - 4]
lea eax, [eax + ebx*4]
push eax
push dword ptr [esi + 010h]
db 0E8h,02Bh,0FFh,0FFh,0FFh ; call 0x77429f
add ebx, eax
inc edi
cmp edi, dword ptr [esi + 014h]
jb short loc_774362
jmp short loc_7743bd
loc_77437e:
push dword ptr [ebp + 0Ch]
push dword ptr [esi + 018h]
db 0E9h,06Fh,0FFh,0FFh,0FFh ; jmp 0x7742f8
loc_774389:
mov edi, dword ptr [ebp + 0Ch]
loc_77438c:
cmp dword ptr [esi + 4], 1
jne short loc_7743aa
mov ecx, dword ptr [ebp - 4]
lea eax, [edi + ebx*4]
push eax
push dword ptr [esi + 8]
db 0E8h,0FEh,0FEh,0FFh,0FFh ; call 0x77429f
mov esi, dword ptr [esi + 0Ch]
add ebx, eax
test esi, esi
jne short loc_77438c
loc_7743aa:
test esi, esi
je short loc_7743bd
mov ecx, dword ptr [ebp - 4]
lea eax, [edi + ebx*4]
push eax
push esi
db 0E8h,0E4h,0FEh,0FFh,0FFh ; call 0x77429f
add ebx, eax
loc_7743bd:
mov eax, ebx
pop ebx
loc_7743c0:
pop edi
pop esi
leave
ret 8
loc_7743c6:
dd offset loc_77431c
dd offset loc_774323
dd offset loc_774328
dd offset loc_77432f
dd offset loc_774336
dd offset loc_774323
dd offset loc_774328
dd offset loc_77432f
dd offset loc_774336
dd offset loc_774350
dd offset loc_77433d
dd offset loc_774344
dd offset loc_77434b
.text ends
end
