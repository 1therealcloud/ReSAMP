.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern TheText:byte
extern _Z13GxtCharStrcpyPcPKc:near
extern _Z14AsciiToGxtCharPKcPc:near
extern _Z14GxtCharToAsciiPch:near
extern _ZN13CLocalisation6MetricEv:near
extern _ZN5CFont25FilterOutTokensFromStringEPt:near
extern _ZN5CText3GetEPKc:near
extern a0_2f:byte
extern aD:byte
extern aD0D:byte
extern aDD_:byte
extern aDS:byte
extern aDSD:byte
extern aD_1:byte
extern aDkgs:byte
extern aDlbs:byte
extern aFest_oo:byte
extern aSt_mile:byte
extern aSt_secs:byte
extern a_2f:byte
extern a_2fS:byte
extern a_2fS_2f:byte
extern a_2fS_2f_0:byte
extern a_2f_0:byte
extern a_2fft:byte
extern a_2fm:byte
extern gGxtString:byte
extern gGxtString2:byte
extern sprintf:near
extern tempStatsBuf:byte
extern unk_859f60:byte
extern unk_863f0c:byte
public _ZN6CStats13BuildStatLineEPcPviS1_i
public loc_5592c7
public loc_559314
public loc_55934f
public loc_55936d
public loc_559387
public loc_559399
public loc_5593ab
public loc_5593c5
public loc_5593ee
public loc_559406
public loc_559418
public loc_55942a
public loc_559442
public loc_559481
public loc_5594b0
public loc_5594c5
public loc_5594ca
public loc_5594d7
public loc_559509
public loc_559510
.text segment byte public use32 'CODE'
_ZN6CStats13BuildStatLineEPcPviS1_i:
push ebp
mov ebp, esp
and esp, 0FFFFFFF8h
sub esp, 8
push esi
push edi
mov edi, dword ptr [ebp + 8]
test edi, edi
db 0Fh,084h,0C3h,02h,00h,00h ; je 0x559509
mov eax, dword ptr [ebp + 018h]
dec eax
mov eax, dword ptr [ebp + 014h]
mov byte ptr ds:[tempStatsBuf], 0
db 0Fh,084h,056h,02h,00h,00h ; je 0x5594b0
test eax, eax
je near ptr loc_55934f
mov ecx, dword ptr [ebp + 010h]
sub ecx, 0
je near ptr loc_559314
dec ecx
je short loc_5592c7
sub ecx, 2
db 0Fh,085h,05Dh,02h,00h,00h ; jne 0x5594d7
fld dword ptr [eax]
mov ecx, dword ptr [ebp + 0Ch]
mov edx, dword ptr [ecx]
sub esp, 8
fstp qword ptr [esp]
push 0
push offset aFest_oo
mov ecx, offset TheText
mov dword ptr [esp + 01Ch], edx
call near ptr _ZN5CText3GetEPKc
push eax
call near ptr _Z14GxtCharToAsciiPch
fld dword ptr [esp + 01Ch]
add esp, 8
push eax
sub esp, 8
fstp qword ptr [esp]
push offset a_2fS_2f
push offset tempStatsBuf
call near ptr sprintf
add esp, 01Ch
db 0E9h,010h,02h,00h,00h ; jmp 0x5594d7
loc_5592c7:
fld dword ptr [eax]
mov ecx, dword ptr [ebp + 0Ch]
mov edx, dword ptr [ecx]
sub esp, 8
fstp qword ptr [esp]
push 0
push offset aFest_oo
mov ecx, offset TheText
mov dword ptr [esp + 01Ch], edx
call near ptr _ZN5CText3GetEPKc
push eax
call near ptr _Z14GxtCharToAsciiPch
fld dword ptr [esp + 01Ch]
add esp, 8
push eax
sub esp, 8
fstp qword ptr [esp]
push offset a_2fS_2f_0
push offset tempStatsBuf
call near ptr sprintf
add esp, 01Ch
db 0E9h,0C3h,01h,00h,00h ; jmp 0x5594d7
loc_559314:
mov eax, dword ptr [eax]
mov ecx, dword ptr [ebp + 0Ch]
mov esi, dword ptr [ecx]
push eax
push 0
push offset aFest_oo
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
push eax
call near ptr _Z14GxtCharToAsciiPch
add esp, 8
push eax
push esi
push offset aDSD
push offset tempStatsBuf
call near ptr sprintf
add esp, 014h
db 0E9h,088h,01h,00h,00h ; jmp 0x5594d7
loc_55934f:
mov eax, dword ptr [ebp + 0Ch]
test eax, eax
db 0Fh,084h,07Dh,01h,00h,00h ; je 0x5594d7
mov ecx, dword ptr [ebp + 010h]
cmp ecx, 9
db 0Fh,087h,071h,01h,00h,00h ; ja 0x5594d7
db 0FFh,024h,08Dh,010h,095h,055h,00h ; jmp dword ptr [ecx*4 + 0x559510]
loc_55936d:
mov edx, dword ptr [eax]
push edx
push offset aD
push offset tempStatsBuf
call near ptr sprintf
add esp, 0Ch
jmp near ptr loc_5594d7
loc_559387:
fld dword ptr [eax]
sub esp, 8
fstp qword ptr [esp]
push offset a_2f
jmp near ptr loc_5594ca
loc_559399:
fld dword ptr [eax]
sub esp, 8
fstp qword ptr [esp]
push offset a0_2f
jmp near ptr loc_5594ca
loc_5593ab:
mov eax, dword ptr [eax]
push eax
push offset aD_1
push offset tempStatsBuf
call near ptr sprintf
add esp, 0Ch
jmp near ptr loc_5594d7
loc_5593c5:
mov esi, dword ptr [eax]
mov dword ptr [esp + 0Ch], esi
call near ptr _ZN13CLocalisation6MetricEv
test al, al
je short loc_5593ee
fild dword ptr [esp + 0Ch]
sub esp, 8
fmul dword ptr ds:[unk_863f0c]
fstp qword ptr [esp]
push offset aDkgs
jmp near ptr loc_5594ca
loc_5593ee:
push esi
push offset aDlbs
push offset tempStatsBuf
call near ptr sprintf
add esp, 0Ch
jmp near ptr loc_5594d7
loc_559406:
fld dword ptr [eax]
sub esp, 8
fstp qword ptr [esp]
push offset a_2f_0
jmp near ptr loc_5594ca
loc_559418:
fld dword ptr [eax]
sub esp, 8
fstp qword ptr [esp]
push offset a_2fm
jmp near ptr loc_5594ca
loc_55942a:
fld dword ptr [eax]
sub esp, 8
fmul dword ptr ds:[unk_859f60]
fstp qword ptr [esp]
push offset a_2fft
jmp near ptr loc_5594ca
loc_559442:
mov ecx, dword ptr [eax]
push 0
mov dword ptr [esp + 010h], ecx
push offset aSt_mile
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
push eax
call near ptr _Z14GxtCharToAsciiPch
fld dword ptr [esp + 014h]
add esp, 8
push eax
sub esp, 8
fstp qword ptr [esp]
push offset a_2fS
push offset tempStatsBuf
call near ptr sprintf
add esp, 014h
jmp short loc_5594d7
loc_559481:
mov esi, dword ptr [eax]
push 0
push offset aSt_secs
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
push eax
call near ptr _Z14GxtCharToAsciiPch
push eax
push esi
push offset aDS
push offset tempStatsBuf
call near ptr sprintf
add esp, 018h
jmp short loc_5594d7
loc_5594b0:
mov eax, dword ptr [eax]
cmp eax, 0Ah
mov edx, dword ptr [ebp + 0Ch]
mov ecx, dword ptr [edx]
push eax
push ecx
jge short loc_5594c5
push offset aD0D
jmp short loc_5594ca
loc_5594c5:
push offset aDD_
loc_5594ca:
push offset tempStatsBuf
call near ptr sprintf
add esp, 010h
loc_5594d7:
push edi
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
push eax
push offset gGxtString
call near ptr _Z13GxtCharStrcpyPcPKc
push offset gGxtString
call near ptr _ZN5CFont25FilterOutTokensFromStringEPt
push offset gGxtString2
push offset tempStatsBuf
call near ptr _Z14AsciiToGxtCharPKcPc
add esp, 014h
loc_559509:
pop edi
pop esi
mov esp, ebp
pop ebp
ret
db 090h
loc_559510:
dd offset loc_55936d
db 087h,093h,055h,00h,099h,093h,055h,00h,06h,094h,055h,00h,0ABh,093h,055h,00h
db 0C5h,093h,055h,00h,042h,094h,055h,00h,018h,094h,055h,00h,02Ah,094h,055h,00h
db 081h,094h,055h,00h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
