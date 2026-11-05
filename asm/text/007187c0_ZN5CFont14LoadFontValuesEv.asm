.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CFileLoader8LoadLineEi:near
extern _ZN5CFont4SizeE:byte
extern _ZN8CFileMgr6SetDirEPKc:near
extern _ZN8CFileMgr8OpenFileEPKcS1_:near
extern _ZN8CFileMgr9CloseFileEi:near
extern aD:byte
extern aDDDDDDDD:byte
extern aDataFonts_dat:byte
extern aFont_id:byte
extern aProp:byte
extern aReplacement_sp:byte
extern aS:byte
extern aTotal_fonts:byte
extern aUnprop:byte
extern gta_empty_string:byte
extern mode:byte
extern sscanf:near
extern unk_c71980:byte
extern unk_c71981:byte
public _ZN5CFont14LoadFontValuesEv
public loc_7187f5
public loc_71884d
public loc_718883
public loc_7188c8
public loc_7188f0
public loc_718937
public loc_718949
public loc_718989
public loc_71899c
.text segment byte public use32 'CODE'
_ZN5CFont14LoadFontValuesEv:
sub esp, 040h
push ebx
push ebp
push offset gta_empty_string
xor bl, bl
call near ptr _ZN8CFileMgr6SetDirEPKc
push offset mode
push offset aDataFonts_dat
call near ptr _ZN8CFileMgr8OpenFileEPKcS1_
mov ebp, eax
push ebp
call near ptr _ZN11CFileLoader8LoadLineEi
add esp, 010h
test eax, eax
je near ptr loc_71899c
push esi
push edi
loc_7187f5:
mov cl, byte ptr [eax]
cmp cl, 023h
je near ptr loc_718989
test cl, cl
je near ptr loc_718989
lea ecx, [esp + 030h]
push ecx
push offset aS
push eax
call near ptr sscanf
add esp, 0Ch
mov edi, offset aTotal_fonts
lea esi, [esp + 030h]
mov ecx, 0Eh
xor edx, edx
repe cmpsb
jne short loc_71884d
push ebp
call near ptr _ZN11CFileLoader8LoadLineEi
lea ecx, [esp + 014h]
push ecx
push offset aD
push eax
call near ptr sscanf
add esp, 010h
jmp near ptr loc_718989
loc_71884d:
mov edi, offset aFont_id
lea esi, [esp + 030h]
mov ecx, 0Ah
xor edx, edx
repe cmpsb
jne short loc_718883
push ebp
call near ptr _ZN11CFileLoader8LoadLineEi
lea ecx, [esp + 014h]
push ecx
push offset aD
push eax
call near ptr sscanf
mov bl, byte ptr [esp + 020h]
add esp, 010h
jmp near ptr loc_718989
loc_718883:
mov edi, offset aReplacement_sp
lea esi, [esp + 030h]
mov ecx, 019h
xor edx, edx
repe cmpsb
jne short loc_7188c8
push ebp
call near ptr _ZN11CFileLoader8LoadLineEi
lea ecx, [esp + 014h]
push ecx
push offset aD
push eax
call near ptr sscanf
mov al, byte ptr [esp + 020h]
movzx edx, bl
add esp, 010h
imul edx, edx, 0D2h
mov byte ptr [edx + unk_c71980], al
jmp near ptr loc_718989
loc_7188c8:
mov edi, offset aProp
lea esi, [esp + 030h]
mov ecx, 7
xor edx, edx
repe cmpsb
jne short loc_718949
movzx esi, bl
imul esi, esi, 0D2h
add esi, offset _ZN5CFont4SizeE
mov edi, 01Ah
loc_7188f0:
push ebp
call near ptr _ZN11CFileLoader8LoadLineEi
lea ecx, [esp + 030h]
push ecx
lea edx, [esp + 030h]
push edx
lea ecx, [esp + 030h]
push ecx
lea edx, [esp + 030h]
push edx
lea ecx, [esp + 030h]
push ecx
lea edx, [esp + 030h]
push edx
lea ecx, [esp + 030h]
push ecx
lea edx, [esp + 030h]
push edx
push offset aDDDDDDDD
push eax
call near ptr sscanf
mov eax, esi
add esp, 02Ch
lea ecx, [esp + 010h]
mov esi, 8
loc_718937:
mov dl, byte ptr [ecx]
add ecx, 4
mov byte ptr [eax], dl
inc eax
dec esi
jne short loc_718937
dec edi
mov esi, eax
jne short loc_7188f0
jmp short loc_718989
loc_718949:
mov edi, offset aUnprop
lea esi, [esp + 030h]
mov ecx, 9
xor eax, eax
repe cmpsb
jne short loc_718989
push ebp
call near ptr _ZN11CFileLoader8LoadLineEi
lea ecx, [esp + 014h]
push ecx
push offset aD
push eax
call near ptr sscanf
mov al, byte ptr [esp + 020h]
movzx edx, bl
add esp, 010h
imul edx, edx, 0D2h
mov byte ptr [edx + unk_c71981], al
loc_718989:
push ebp
call near ptr _ZN11CFileLoader8LoadLineEi
add esp, 4
test eax, eax
jne near ptr loc_7187f5
pop edi
pop esi
loc_71899c:
push ebp
call near ptr _ZN8CFileMgr9CloseFileEi
add esp, 4
pop ebp
pop ebx
add esp, 040h
ret
db 090h,090h,090h,090h,090h
.text ends
end
