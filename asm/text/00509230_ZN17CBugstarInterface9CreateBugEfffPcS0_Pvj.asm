.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17CBugstarInterface7SendMsgEjPvj:near
extern _ZN4CBug10AppendDataEPvj:near
extern _ZN4CBug10BeginFieldEPKcS1_:near
extern _ZN4CBug11SetPlatformEj:near
extern _ZdlPv:near
extern _Znwj:near
extern _eh_handler_509230:near
extern aF:byte
extern aGrid:byte
extern aImage:byte
extern aSa:byte
extern aScreenshot:byte
extern aText:byte
extern aXcoord:byte
extern aYcoord:byte
extern aZcoord:byte
extern sprintf:near
public _ZN17CBugstarInterface9CreateBugEfffPcS0_Pvj
public loc_509270
public loc_5092d4
public loc_509360
public loc_509400
public loc_5094a0
public loc_509521
public loc_50961d
.text segment byte public use32 'CODE'
_ZN17CBugstarInterface9CreateBugEfffPcS0_Pvj:
push ebp
mov ebp, esp
and esp, 0FFFFFFF8h
push -1
push offset _eh_handler_509230
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 058h
push ebx
xor eax, eax
push esi
push edi
mov dword ptr [esp + 014h], ecx
mov dword ptr [esp + 018h], eax
mov dword ptr [esp + 01Ch], eax
mov esi, dword ptr [ebp + 018h]
mov dword ptr [esp + 06Ch], eax
mov eax, esi
lea ecx, [eax + 1]
jmp short loc_509270
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_509270:
mov dl, byte ptr [eax]
inc eax
test dl, dl
jne short loc_509270
sub eax, ecx
mov edi, eax
lea eax, [edi + 8]
push eax
mov dword ptr [esp + 014h], eax
call near ptr _Znwj
mov ebx, eax
mov ecx, edi
mov eax, ecx
shr ecx, 2
mov dword ptr [ebx + 4], edi
mov dword ptr [ebx], 0
lea edi, [ebx + 8]
rep movsd
mov ecx, eax
and ecx, 3
rep movsb
mov ecx, dword ptr [esp + 014h]
add esp, 4
push ecx
push ebx
lea ecx, [esp + 020h]
call near ptr _ZN4CBug10AppendDataEPvj
push ebx
call near ptr _ZdlPv
add esp, 4
push 1
lea ecx, [esp + 01Ch]
call near ptr _ZN4CBug11SetPlatformEj
mov eax, offset aSa
lea ecx, [eax + 1]
loc_5092d4:
mov dl, byte ptr [eax]
inc eax
test dl, dl
jne short loc_5092d4
sub eax, ecx
mov esi, eax
lea eax, [esi + 8]
push eax
mov dword ptr [esp + 014h], eax
call near ptr _Znwj
mov ebx, eax
mov eax, dword ptr [esp + 014h]
mov ecx, esi
mov edx, ecx
shr ecx, 2
mov dword ptr [ebx + 4], esi
mov dword ptr [ebx], 0Ah
mov esi, offset aSa
lea edi, [ebx + 8]
rep movsd
add esp, 4
mov ecx, edx
and ecx, 3
push eax
rep movsb
push ebx
lea ecx, [esp + 020h]
call near ptr _ZN4CBug10AppendDataEPvj
push ebx
call near ptr _ZdlPv
fld dword ptr [ebp + 8]
push ecx
fstp qword ptr [esp]
lea ecx, [esp + 028h]
push offset aF
push ecx
call near ptr sprintf
add esp, 010h
push offset aText
push offset aXcoord
lea ecx, [esp + 020h]
call near ptr _ZN4CBug10BeginFieldEPKcS1_
lea eax, [esp + 020h]
lea ecx, [eax + 1]
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_509360:
mov dl, byte ptr [eax]
inc eax
test dl, dl
jne short loc_509360
sub eax, ecx
mov esi, eax
lea eax, [esi + 4]
push eax
mov dword ptr [esp + 014h], eax
call near ptr _Znwj
mov ebx, eax
mov eax, dword ptr [esp + 014h]
mov ecx, esi
mov edx, ecx
shr ecx, 2
mov dword ptr [ebx], esi
lea esi, [esp + 024h]
lea edi, [ebx + 4]
rep movsd
add esp, 4
mov ecx, edx
and ecx, 3
push eax
rep movsb
push ebx
lea ecx, [esp + 020h]
call near ptr _ZN4CBug10AppendDataEPvj
push ebx
call near ptr _ZdlPv
add esp, 4
push 4
lea ecx, [esp + 014h]
push ecx
lea ecx, [esp + 020h]
mov dword ptr [esp + 018h], 0
call near ptr _ZN4CBug10AppendDataEPvj
fld dword ptr [ebp + 0Ch]
sub esp, 8
fstp qword ptr [esp]
lea edx, [esp + 028h]
push offset aF
push edx
call near ptr sprintf
add esp, 010h
push offset aText
push offset aYcoord
lea ecx, [esp + 020h]
call near ptr _ZN4CBug10BeginFieldEPKcS1_
lea eax, [esp + 020h]
lea ecx, [eax + 1]
jmp short loc_509400
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_509400:
mov dl, byte ptr [eax]
inc eax
test dl, dl
jne short loc_509400
sub eax, ecx
mov esi, eax
lea eax, [esi + 4]
push eax
mov dword ptr [esp + 014h], eax
call near ptr _Znwj
mov ebx, eax
mov ecx, esi
mov eax, ecx
shr ecx, 2
mov dword ptr [ebx], esi
lea esi, [esp + 024h]
lea edi, [ebx + 4]
rep movsd
mov ecx, eax
and ecx, 3
rep movsb
mov ecx, dword ptr [esp + 014h]
add esp, 4
push ecx
push ebx
lea ecx, [esp + 020h]
call near ptr _ZN4CBug10AppendDataEPvj
push ebx
call near ptr _ZdlPv
add esp, 4
push 4
lea edx, [esp + 014h]
push edx
lea ecx, [esp + 020h]
mov dword ptr [esp + 018h], 0
call near ptr _ZN4CBug10AppendDataEPvj
fld dword ptr [ebp + 010h]
sub esp, 8
fstp qword ptr [esp]
lea eax, [esp + 028h]
push offset aF
push eax
call near ptr sprintf
add esp, 010h
push offset aText
push offset aZcoord
lea ecx, [esp + 020h]
call near ptr _ZN4CBug10BeginFieldEPKcS1_
lea eax, [esp + 020h]
lea ecx, [eax + 1]
jmp short loc_5094a0
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5094a0:
mov dl, byte ptr [eax]
inc eax
test dl, dl
jne short loc_5094a0
sub eax, ecx
mov esi, eax
lea eax, [esi + 4]
push eax
mov dword ptr [esp + 014h], eax
call near ptr _Znwj
mov ebx, eax
mov eax, dword ptr [esp + 014h]
mov ecx, esi
mov edx, ecx
shr ecx, 2
mov dword ptr [ebx], esi
lea esi, [esp + 024h]
lea edi, [ebx + 4]
rep movsd
add esp, 4
mov ecx, edx
and ecx, 3
push eax
rep movsb
push ebx
lea ecx, [esp + 020h]
call near ptr _ZN4CBug10AppendDataEPvj
push ebx
call near ptr _ZdlPv
add esp, 4
push 4
lea ecx, [esp + 014h]
push ecx
lea ecx, [esp + 020h]
mov dword ptr [esp + 018h], 0
call near ptr _ZN4CBug10AppendDataEPvj
push offset aText
push offset aGrid
lea ecx, [esp + 020h]
call near ptr _ZN4CBug10BeginFieldEPKcS1_
mov esi, dword ptr [ebp + 014h]
mov eax, esi
lea ecx, [eax + 1]
loc_509521:
mov dl, byte ptr [eax]
inc eax
test dl, dl
jne short loc_509521
sub eax, ecx
mov edi, eax
lea eax, [edi + 4]
push eax
mov dword ptr [esp + 014h], eax
call near ptr _Znwj
mov ebx, eax
mov eax, dword ptr [esp + 014h]
mov ecx, edi
mov edx, ecx
shr ecx, 2
mov dword ptr [ebx], edi
lea edi, [ebx + 4]
rep movsd
add esp, 4
mov ecx, edx
and ecx, 3
push eax
rep movsb
push ebx
lea ecx, [esp + 020h]
call near ptr _ZN4CBug10AppendDataEPvj
push ebx
call near ptr _ZdlPv
add esp, 4
push 4
lea ecx, [esp + 014h]
push ecx
lea ecx, [esp + 020h]
mov dword ptr [esp + 018h], 0
call near ptr _ZN4CBug10AppendDataEPvj
push offset aImage
push offset aScreenshot
lea ecx, [esp + 020h]
call near ptr _ZN4CBug10BeginFieldEPKcS1_
mov esi, dword ptr [ebp + 020h]
lea eax, [esi + 4]
push eax
mov dword ptr [esp + 014h], eax
call near ptr _Znwj
mov ebx, eax
mov eax, dword ptr [esp + 014h]
mov ecx, esi
mov edx, ecx
shr ecx, 2
mov dword ptr [ebx], esi
mov esi, dword ptr [ebp + 01Ch]
lea edi, [ebx + 4]
rep movsd
add esp, 4
mov ecx, edx
and ecx, 3
push eax
rep movsb
push ebx
lea ecx, [esp + 020h]
call near ptr _ZN4CBug10AppendDataEPvj
push ebx
call near ptr _ZdlPv
add esp, 4
push 4
lea ecx, [esp + 014h]
push ecx
lea ecx, [esp + 020h]
mov dword ptr [esp + 018h], 0
call near ptr _ZN4CBug10AppendDataEPvj
mov edx, dword ptr [esp + 01Ch]
mov esi, dword ptr [esp + 018h]
mov ecx, dword ptr [esp + 014h]
push edx
push esi
push 0
call near ptr _ZN17CBugstarInterface7SendMsgEjPvj
test esi, esi
mov dword ptr [esp + 06Ch], 0FFFFFFFFh
je short loc_50961d
push esi
call near ptr _ZdlPv
add esp, 4
loc_50961d:
mov ecx, dword ptr [esp + 064h]
pop edi
pop esi
mov dword ptr fs:[0], ecx
pop ebx
mov esp, ebp
pop ebp
ret 01Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
