.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern TheText:byte
extern _ZN12CCutsceneMgr10ms_runningE:byte
extern _ZN4CHud14SetHelpMessageEPcbbb:near
extern _ZN5CText3GetEPKc:near
extern _ZN6CCheat13m_CheatStringE:byte
extern _ZN6CCheat15m_aCheatsActiveE:byte
extern _ZN6CCheat16m_aCheatHashKeysE:byte
extern _ZN6CCheat17m_aCheatFunctionsE:byte
extern _ZN6CCheat19m_bHasPlayerCheatedE:byte
extern _ZN6CStats13IncrementStatEtf:near
extern _ZN7CKeyGen6GetKeyEPKc:near
extern aCheat8:byte
extern key:byte
extern unk_969111:byte
extern unk_969112:byte
extern unk_96912d:byte
public _ZN6CCheat16AddToCheatStringEc
public loc_4384a0
public loc_4384c7
public loc_4384e0
public loc_438500
public loc_438510
public loc_438530
public loc_438548
public loc_43854d
public loc_43858e
public loc_4385a3
public loc_4385a5
.text segment byte public use32 'CODE'
_ZN6CCheat16AddToCheatStringEc:
mov al, byte ptr ds:[_ZN12CCutsceneMgr10ms_runningE]
sub esp, 020h
push ebx
xor ebx, ebx
db 03Ah,0C3h ; cmp al, bl
jne near ptr loc_4385a5
mov eax, 01Ch
jmp short loc_4384a0
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_4384a0:
dec eax
mov cl, byte ptr [eax + unk_969111]
mov byte ptr [eax + unk_969112], cl
jns short loc_4384a0
mov dl, byte ptr [esp + 028h]
mov eax, offset _ZN6CCheat13m_CheatStringE
mov byte ptr ds:[_ZN6CCheat13m_CheatStringE], dl
mov byte ptr ds:[unk_96912d], bl
lea edx, [eax + 1]
loc_4384c7:
mov cl, byte ptr [eax]
inc eax
db 03Ah,0CBh ; cmp cl, bl
jne short loc_4384c7
sub eax, edx
cmp eax, 6
jb near ptr loc_4385a5
xor ecx, ecx
jmp short loc_4384e0
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_4384e0:
mov dl, byte ptr [ecx + _ZN6CCheat13m_CheatStringE]
mov byte ptr [esp + ecx*1 + 4], dl
inc ecx
db 03Ah,0D3h ; cmp dl, bl
jne short loc_4384e0
cmp eax, 6
push esi
push edi
mov edi, eax
jl near ptr loc_4385a3
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_438500:
lea eax, [esp + 0Ch]
push eax
call near ptr _ZN7CKeyGen6GetKeyEPKc
add esp, 4
xor esi, esi
nop
loc_438510:
cmp dword ptr [esi*4 + _ZN6CCheat16m_aCheatHashKeysE], eax
je short loc_438530
inc esi
cmp esi, 05Ch
jl short loc_438510
mov byte ptr [esp + edi*1 + 0Bh], bl
dec edi
cmp edi, 6
jge short loc_438500
pop edi
pop esi
pop ebx
add esp, 020h
ret
loc_438530:
cmp byte ptr [esi + _ZN6CCheat15m_aCheatsActiveE], bl
push ebx
push ebx
mov ecx, offset TheText
push 1
je short loc_438548
push offset aCheat8
jmp short loc_43854d
loc_438548:
push offset key
loc_43854d:
call near ptr _ZN5CText3GetEPKc
push eax
call near ptr _ZN4CHud14SetHelpMessageEPcbbb
add esp, 010h
push 03F800000h
push 089h
call near ptr _ZN6CStats13IncrementStatEtf
mov eax, dword ptr [esi*4 + _ZN6CCheat17m_aCheatFunctionsE]
add esp, 8
cmp eax, ebx
mov byte ptr ds:[_ZN6CCheat19m_bHasPlayerCheatedE], 1
je short loc_43858e
call eax
pop edi
pop esi
mov byte ptr ds:[_ZN6CCheat13m_CheatStringE], bl
pop ebx
add esp, 020h
ret
loc_43858e:
cmp byte ptr [esi + _ZN6CCheat15m_aCheatsActiveE], bl
sete cl
mov byte ptr [esi + _ZN6CCheat15m_aCheatsActiveE], cl
mov byte ptr ds:[_ZN6CCheat13m_CheatStringE], bl
loc_4385a3:
pop edi
pop esi
loc_4385a5:
pop ebx
add esp, 020h
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
