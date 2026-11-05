.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AudioEngine:byte
extern _ZN12CAudioEngine24ReportFrontendAudioEventEiff:near
extern _ZN12CMenuManager19DrawControllerBoundEtb:near
extern _ZN4CPad16GetAnaloguePadUpEv:near
extern _ZN4CPad18GetAnaloguePadDownEv:near
extern _ZN4CPad23NewMouseControllerStateE:byte
extern _ZN4CPad23OldMouseControllerStateE:byte
extern _ZN4CPad6GetPadEi:near
extern _ZN6CTimer31m_snTimeInMillisecondsPauseModeE:byte
extern unk_b73138:byte
extern unk_b7315c:byte
extern unk_b73174:byte
extern unk_b7317a:byte
extern unk_b733a8:byte
extern unk_b733b6:byte
extern unk_b733b8:byte
extern unk_b733cc:byte
extern unk_b733e4:byte
extern unk_b733ea:byte
extern unk_b7341b:byte
extern unk_b7341c:byte
extern unk_b7342f:byte
extern unk_b73430:byte
extern unk_ba82ac:byte
public _ZN12CMenuManager23RedefineScreenUserInputEPhS0_
public loc_57ef7e
public loc_57ef93
public loc_57ef97
public loc_57efb5
public loc_57efc9
public loc_57efd0
public loc_57efe8
public loc_57eff6
public loc_57f051
public loc_57f058
public loc_57f086
public loc_57f0c7
public loc_57f0ec
public loc_57f0f3
public loc_57f126
public loc_57f131
public loc_57f138
public loc_57f179
public loc_57f19e
public loc_57f1a5
public loc_57f1de
public loc_57f1e9
public loc_57f1f0
public loc_57f213
public loc_57f22b
public loc_57f235
public loc_57f261
public loc_57f2a3
public loc_57f2f1
public loc_57f2f7
public loc_57f2f8
.text segment byte public use32 'CODE'
_ZN12CMenuManager23RedefineScreenUserInputEPhS0_:
push esi
mov esi, ecx
mov al, byte ptr [esi + 01B09h]
test al, al
jne near ptr loc_57f2f8
cmp byte ptr [esi + 015Dh], 026h
push ebx
jne short loc_57ef93
movzx eax, byte ptr [esi + 0B7h]
sub eax, 0
je short loc_57ef7e
dec eax
jne short loc_57ef93
mov bl, 019h
jmp short loc_57ef97
loc_57ef7e:
mov bl, byte ptr [esi + 0D0h]
test bl, bl
setne bl
dec bl
and bl, 0FAh
add bl, 01Ch
jmp short loc_57ef97
loc_57ef93:
mov bl, byte ptr [esp + 0Ch]
loc_57ef97:
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b733cc], 0
je short loc_57efb5
cmp word ptr ds:[unk_b7315c], 0
je short loc_57efc9
loc_57efb5:
cmp word ptr ds:[unk_b733ea], 0
je short loc_57efd0
cmp word ptr ds:[unk_b7317a], 0
jne short loc_57efd0
loc_57efc9:
mov al, byte ptr [esi + 030h]
test al, al
jl short loc_57efe8
loc_57efd0:
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr [eax + 020h], 0
je short loc_57eff6
cmp word ptr [eax + 050h], 0
jne short loc_57eff6
loc_57efe8:
mov eax, dword ptr [esp + 0Ch]
mov byte ptr [esi + 0B8h], 0
mov byte ptr [eax], 1
loc_57eff6:
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b733e4], 0
je short loc_57f051
cmp word ptr ds:[unk_b73174], 0
jne short loc_57f051
cmp byte ptr [esi + 015Dh], 026h
jne short loc_57f051
mov al, byte ptr [esi + 01B15h]
test al, al
jne short loc_57f051
lea ecx, [esi + 038h]
mov dword ptr [esi + 01B00h], 010h
mov byte ptr [esi + 01B09h], 1
mov byte ptr [esi + 01B08h], 1
mov byte ptr [esi + 01B0Ah], 1
mov dword ptr [esi + 0F0h], ecx
jmp short loc_57f058
loc_57f051:
mov byte ptr [esi + 01B15h], 0
loc_57f058:
mov edx, dword ptr ds:[_ZN6CTimer31m_snTimeInMillisecondsPauseModeE]
sub edx, dword ptr ds:[unk_ba82ac]
cmp edx, 0C8h
jbe short loc_57f086
xor eax, eax
mov dword ptr [esi + 01AF0h], eax
mov byte ptr [esi + 01AF4h], al
mov ecx, dword ptr ds:[_ZN6CTimer31m_snTimeInMillisecondsPauseModeE]
mov dword ptr ds:[unk_ba82ac], ecx
loc_57f086:
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b733b6], 0
jne short loc_57f0ec
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPad16GetAnaloguePadUpEv
test al, al
jne short loc_57f0ec
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr [eax + 010h], 0
je short loc_57f0c7
cmp word ptr [eax + 040h], 0
je short loc_57f0ec
loc_57f0c7:
push 0
call near ptr _ZN4CPad6GetPadEi
mov al, byte ptr ds:[unk_b7341b]
add esp, 4
test al, al
je short loc_57f131
mov al, byte ptr ds:[unk_b7342f]
test al, al
jne short loc_57f131
mov byte ptr [esi + 0B8h], 1
jmp short loc_57f0f3
loc_57f0ec:
mov byte ptr [esi + 0B8h], 0
loc_57f0f3:
mov al, byte ptr [esi + 01AF2h]
test al, al
jne short loc_57f138
mov eax, dword ptr [esi + 090h]
test eax, eax
mov byte ptr [esi + 01AF2h], 1
mov edx, dword ptr ds:[_ZN6CTimer31m_snTimeInMillisecondsPauseModeE]
mov dword ptr ds:[unk_ba82ac], edx
jne short loc_57f126
movzx eax, bl
dec eax
mov dword ptr [esi + 090h], eax
jmp short loc_57f138
loc_57f126:
jle short loc_57f138
dec eax
mov dword ptr [esi + 090h], eax
jmp short loc_57f138
loc_57f131:
mov byte ptr [esi + 01AF2h], 0
loc_57f138:
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b733b8], 0
jne short loc_57f19e
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPad18GetAnaloguePadDownEv
test al, al
jne short loc_57f19e
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr [eax + 012h], 0
je short loc_57f179
cmp word ptr [eax + 042h], 0
je short loc_57f19e
loc_57f179:
push 0
call near ptr _ZN4CPad6GetPadEi
mov al, byte ptr ds:[unk_b7341c]
add esp, 4
test al, al
je short loc_57f1e9
mov al, byte ptr ds:[unk_b73430]
test al, al
jne short loc_57f1e9
mov byte ptr [esi + 0B8h], 1
jmp short loc_57f1a5
loc_57f19e:
mov byte ptr [esi + 0B8h], 0
loc_57f1a5:
mov al, byte ptr [esi + 01AF3h]
test al, al
jne short loc_57f1f0
movzx eax, bl
mov byte ptr [esi + 01AF3h], 1
mov ecx, dword ptr ds:[_ZN6CTimer31m_snTimeInMillisecondsPauseModeE]
mov dword ptr ds:[unk_ba82ac], ecx
lea ecx, [eax - 1]
mov eax, dword ptr [esi + 090h]
cmp eax, ecx
jne short loc_57f1de
mov dword ptr [esi + 090h], 0
jmp short loc_57f1f0
loc_57f1de:
jge short loc_57f1f0
inc eax
mov dword ptr [esi + 090h], eax
jmp short loc_57f1f0
loc_57f1e9:
mov byte ptr [esi + 01AF3h], 0
loc_57f1f0:
push edi
push 0
call near ptr _ZN4CPad6GetPadEi
mov edi, dword ptr [esp + 018h]
add esp, 4
cmp word ptr ds:[unk_b733a8], 0
je short loc_57f213
cmp word ptr ds:[unk_b73138], 0
je short loc_57f22b
loc_57f213:
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr [eax + 01Eh], 0
je short loc_57f235
cmp word ptr [eax + 04Eh], 0
jne short loc_57f235
loc_57f22b:
mov byte ptr [esi + 0B8h], 0
mov byte ptr [edi], 1
loc_57f235:
push 0
call near ptr _ZN4CPad6GetPadEi
mov al, byte ptr ds:[_ZN4CPad23NewMouseControllerStateE]
add esp, 4
test al, al
mov ebx, 3
je short loc_57f261
mov al, byte ptr ds:[_ZN4CPad23OldMouseControllerStateE]
test al, al
jne short loc_57f261
cmp dword ptr [esi + 01B00h], ebx
jne short loc_57f261
mov byte ptr [edi], 1
loc_57f261:
push 0
call near ptr _ZN4CPad6GetPadEi
mov al, byte ptr ds:[_ZN4CPad23NewMouseControllerStateE]
add esp, 4
test al, al
je short loc_57f2a3
mov al, byte ptr ds:[_ZN4CPad23OldMouseControllerStateE]
test al, al
jne short loc_57f2a3
cmp dword ptr [esi + 01B00h], 4
jne short loc_57f2a3
push 03F800000h
push 0
push 1
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine24ReportFrontendAudioEventEiff
mov dword ptr [esi + 01B00h], 5
loc_57f2a3:
cmp byte ptr [edi], 0
pop edi
je short loc_57f2f7
mov al, byte ptr [esi + 01AE9h]
test al, al
je short loc_57f2f1
mov bl, byte ptr [esi + 0B7h]
test bl, bl
push 1
sete dl
push 045h
mov ecx, esi
mov byte ptr [esi + 0B7h], dl
call near ptr _ZN12CMenuManager19DrawControllerBoundEtb
mov al, byte ptr [esi + 01AE9h]
test al, al
jne short loc_57f2f7
mov dl, byte ptr [esi + 0B7h]
test dl, dl
setne al
inc al
pop ebx
mov byte ptr [esi + 01AEAh], al
pop esi
ret 8
loc_57f2f1:
mov byte ptr [esi + 01AEAh], bl
loc_57f2f7:
pop ebx
loc_57f2f8:
pop esi
ret 8
db 090h,090h,090h,090h
.text ends
end
