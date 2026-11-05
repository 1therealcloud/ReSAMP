.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern SetMatrixPosAndTarget:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN7CMatrix14SetRotateZOnlyEf:near
extern _ZN7CMatrix16SetTranslateOnlyEfff:near
extern unk_858b3c:byte
extern unk_858b44:byte
extern unk_858c54:byte
extern unk_858cdc:byte
extern unk_8729f8:byte
extern unk_8729fc:byte
extern unk_872a00:byte
public SetBigScreenCameraMatrix
public loc_7266e7
public loc_726771
public loc_7267e5
public loc_726876
public loc_72688e
public loc_7268c0
public loc_7268d0
.text segment byte public use32 'CODE'
SetBigScreenCameraMatrix:
sub esp, 020h
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
push esi
xor edx, edx
mov eax, ecx
mov esi, 03E8h
div esi
and eax, 01Fh
cmp eax, 019h
mov dword ptr [esp + 8], eax
mov dword ptr [esp + 4], edx
db 0Fh,087h,09Dh,01h,00h,00h ; ja 0x726876
db 0Fh,0B6h,090h ; movzx edx, byte ptr [eax + 0x7268d0]
dd offset loc_7268d0
db 0FFh,024h,095h ; jmp dword ptr [edx*4 + 0x7268c0]
dd offset loc_7268c0
loc_7266e7:
fild dword ptr [esp + 4]
sub esp, 0Ch
mov eax, esp
mov dword ptr [esp + 018h], 0C49E2CCDh
fmul dword ptr ds:[unk_858cdc]
mov ecx, dword ptr [esp + 018h]
fiadd dword ptr [esp + 014h]
mov dword ptr [eax], ecx
mov dword ptr [esp + 01Ch], 0C34F8000h
mov edx, dword ptr [esp + 01Ch]
mov dword ptr [eax + 4], edx
mov dword ptr [esp + 020h], 04483A666h
mov ecx, dword ptr [esp + 020h]
mov dword ptr [eax + 8], ecx
fmul dword ptr ds:[unk_858b44]
sub esp, 0Ch
mov edx, esp
fsub dword ptr ds:[unk_872a00]
mov dword ptr [esp + 034h], 0C3608000h
mov ecx, dword ptr [esp + 034h]
mov dword ptr [esp + 038h], 044850666h
fstp dword ptr [esp + 030h]
mov eax, dword ptr [esp + 030h]
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 038h]
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [esp + 040h]
push ecx
mov dword ptr [edx + 8], eax
call near ptr SetMatrixPosAndTarget
add esp, 01Ch
pop esi
add esp, 020h
ret
loc_726771:
sub esp, 0Ch
mov edx, esp
mov dword ptr [esp + 024h], 0C4AF5000h
mov eax, dword ptr [esp + 024h]
mov dword ptr [edx], eax
mov dword ptr [esp + 028h], 0C312CCCDh
mov ecx, dword ptr [esp + 028h]
mov dword ptr [edx + 4], ecx
mov dword ptr [esp + 02Ch], 044826333h
mov eax, dword ptr [esp + 02Ch]
mov dword ptr [edx + 8], eax
sub esp, 0Ch
mov dword ptr [esp + 024h], 0C4AFCCCDh
mov edx, dword ptr [esp + 024h]
mov ecx, esp
mov dword ptr [ecx], edx
mov dword ptr [esp + 028h], 0C3074CCDh
mov eax, dword ptr [esp + 028h]
mov dword ptr [ecx + 4], eax
mov eax, dword ptr [esp + 040h]
mov dword ptr [esp + 02Ch], 04482B4CDh
mov edx, dword ptr [esp + 02Ch]
push eax
mov dword ptr [ecx + 8], edx
call near ptr SetMatrixPosAndTarget
add esp, 01Ch
pop esi
add esp, 020h
ret
loc_7267e5:
fild dword ptr [esp + 4]
add eax, -016h
mov dword ptr [esp + 8], eax
sub esp, 0Ch
fmul dword ptr ds:[unk_858cdc]
mov ecx, esp
fiadd dword ptr [esp + 014h]
mov dword ptr [esp + 024h], 0C4B28000h
mov edx, dword ptr [esp + 024h]
mov dword ptr [ecx], edx
mov dword ptr [esp + 028h], 0C380599Ah
mov eax, dword ptr [esp + 028h]
mov dword ptr [ecx + 4], eax
sub esp, 0Ch
fmul dword ptr ds:[unk_858b3c]
mov dword ptr [esp + 024h], 0C4B8E000h
mov eax, esp
fadd dword ptr ds:[unk_8729fc]
mov dword ptr [esp + 028h], 0C3914000h
mov dword ptr [esp + 02Ch], 044897148h
fstp dword ptr [esp + 038h]
mov edx, dword ptr [esp + 038h]
mov dword ptr [ecx + 8], edx
mov ecx, dword ptr [esp + 024h]
mov edx, dword ptr [esp + 028h]
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 02Ch]
mov dword ptr [eax + 4], edx
mov edx, dword ptr [esp + 040h]
push edx
mov dword ptr [eax + 8], ecx
call near ptr SetMatrixPosAndTarget
add esp, 01Ch
pop esi
add esp, 020h
ret
loc_726876:
and ecx, 03FFFh
test ecx, ecx
mov dword ptr [esp + 8], ecx
fild dword ptr [esp + 8]
jge short loc_72688e
fadd dword ptr ds:[unk_858c54]
loc_72688e:
fmul dword ptr ds:[unk_8729f8]
mov esi, dword ptr [esp + 028h]
push ecx
mov ecx, esi
fstp dword ptr [esp]
call near ptr _ZN7CMatrix14SetRotateZOnlyEf
push 04483C000h
push 0C35B0000h
push 0C4AEA000h
mov ecx, esi
call near ptr _ZN7CMatrix16SetTranslateOnlyEfff
pop esi
add esp, 020h
ret
mov edi, edi
loc_7268c0:
dd offset loc_7266e7
dd offset loc_726771
dd offset loc_7267e5
dd offset loc_726876
loc_7268d0:
db 00h,00h,00h,00h,03h,03h,03h,03h,03h,03h,01h,01h,01h,01h,03h,03h
db 03h,03h,03h,03h,03h,03h,02h,02h,02h,02h,090h,090h,090h,090h,090h,090h
.text ends
end
