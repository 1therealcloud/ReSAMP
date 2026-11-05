.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AudioEngine:byte
extern _ZN12CAudioEngine24ReportFrontendAudioEventEiff:near
extern _ZN12CMenuManager17SwitchToNewScreenEa:near
extern _ZN12CMenuManager18ProcessMenuOptionsEaPhh:near
extern _ZN12CMenuManager19CheckSliderMovementEa:near
extern _ZN12CMenuManager22GetNumberOfMenuOptionsEv:near
extern _ZN12CMenuManager25CheckRedefineControlInputEv:near
extern _ZN19CGenericGameStorage8ms_SlotsE:byte
extern unk_8ce012:byte
extern unk_8ce01b:byte
extern unk_8ce024:byte
public _ZN12CMenuManager16ProcessUserInputEhhhha
public loc_57b4d8
public loc_57b500
public loc_57b51f
public loc_57b532
public loc_57b542
public loc_57b579
public loc_57b5b0
public loc_57b5d1
public loc_57b5e0
public loc_57b5f8
public loc_57b610
public loc_57b62f
public loc_57b665
public loc_57b6c0
public loc_57b6c9
public loc_57b6d3
public loc_57b70f
public loc_57b743
public loc_57b74a
.text segment byte public use32 'CODE'
_ZN12CMenuManager16ProcessUserInputEhhhha:
push esi
mov esi, ecx
cmp byte ptr [esi + 015Dh], 02Bh
je near ptr loc_57b74a
call near ptr _ZN12CMenuManager25CheckRedefineControlInputEv
test al, al
jne near ptr loc_57b74a
push ebx
push edi
mov ecx, esi
call near ptr _ZN12CMenuManager22GetNumberOfMenuOptionsEv
cmp al, 1
mov bl, 014h
jbe near ptr loc_57b542
mov al, byte ptr [esp + 010h]
test al, al
je near ptr loc_57b542
cmp byte ptr [esi + 015Dh], 5
je short loc_57b4d8
push 03F800000h
push 0
push 3
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine24ReportFrontendAudioEventEiff
loc_57b4d8:
movsx edx, byte ptr [esi + 015Dh]
mov eax, dword ptr [esi + 054h]
imul edx, edx, 0E2h
inc eax
lea ecx, [eax + eax*8]
mov dword ptr [esi + 054h], eax
cmp byte ptr [edx + ecx*2 + unk_8ce012], bl
jne short loc_57b51f
jmp short loc_57b500
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_57b500:
inc eax
mov dword ptr [esi + 054h], eax
movsx edi, byte ptr [esi + 015Dh]
imul edi, edi, 0E2h
mov ecx, eax
lea ecx, [ecx + ecx*8]
cmp byte ptr [edi + ecx*2 + unk_8ce012], bl
je short loc_57b500
loc_57b51f:
cmp eax, 0Ch
jge short loc_57b532
lea eax, [eax + eax*8]
mov cl, byte ptr [edx + eax*2 + unk_8ce012]
test cl, cl
jne short loc_57b542
loc_57b532:
mov al, byte ptr [edx + unk_8ce012]
xor ecx, ecx
cmp al, 1
sete cl
mov dword ptr [esi + 054h], ecx
loc_57b542:
mov ecx, esi
call near ptr _ZN12CMenuManager22GetNumberOfMenuOptionsEv
cmp al, 1
jbe near ptr loc_57b62f
mov al, byte ptr [esp + 014h]
test al, al
je near ptr loc_57b62f
cmp byte ptr [esi + 015Dh], 5
je short loc_57b579
push 03F800000h
push 0
push 3
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine24ReportFrontendAudioEventEiff
loc_57b579:
movsx ecx, byte ptr [esi + 015Dh]
imul ecx, ecx, 0E2h
mov al, byte ptr [ecx + unk_8ce012]
xor edx, edx
cmp al, 1
mov eax, dword ptr [esi + 054h]
sete dl
cmp eax, edx
jle short loc_57b5d1
dec eax
lea edx, [eax + eax*8]
mov dword ptr [esi + 054h], eax
cmp byte ptr [ecx + edx*2 + unk_8ce012], bl
jne near ptr loc_57b62f
mov edi, edi
loc_57b5b0:
dec eax
mov dword ptr [esi + 054h], eax
movsx edx, byte ptr [esi + 015Dh]
imul edx, edx, 0E2h
mov ecx, eax
lea ecx, [ecx + ecx*8]
cmp byte ptr [edx + ecx*2 + unk_8ce012], bl
je short loc_57b5b0
jmp short loc_57b62f
loc_57b5d1:
mov edx, 0Bh
cmp eax, edx
jge short loc_57b5f8
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_57b5e0:
mov eax, dword ptr [esi + 054h]
lea edi, [eax + eax*8]
cmp byte ptr [ecx + edi*2 + unk_8ce024], 0
je short loc_57b5f8
inc eax
cmp eax, edx
mov dword ptr [esi + 054h], eax
jl short loc_57b5e0
loc_57b5f8:
mov eax, dword ptr [esi + 054h]
lea edx, [eax + eax*8]
cmp byte ptr [ecx + edx*2 + unk_8ce012], bl
jne short loc_57b62f
jmp short loc_57b610
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_57b610:
dec dword ptr [esi + 054h]
movsx ecx, byte ptr [esi + 015Dh]
mov eax, dword ptr [esi + 054h]
imul ecx, ecx, 0E2h
lea edx, [eax + eax*8]
cmp byte ptr [ecx + edx*2 + unk_8ce012], bl
je short loc_57b610
loc_57b62f:
mov eax, dword ptr [esp + 018h]
test al, al
je near ptr loc_57b6d3
cmp byte ptr [esi + 015Dh], 026h
jne short loc_57b665
lea ecx, [esi + 038h]
mov byte ptr [esi + 01B09h], 1
mov byte ptr [esi + 01B08h], 1
mov dword ptr [esi + 0F0h], ecx
mov dword ptr [esi + 01B00h], 010h
loc_57b665:
push eax
lea edx, [esp + 020h]
push edx
push 0
mov ecx, esi
call near ptr _ZN12CMenuManager18ProcessMenuOptionsEaPhh
mov al, byte ptr [esp + 01Ch]
test al, al
jne short loc_57b6d3
mov al, byte ptr [esi + 0F4h]
test al, al
jne short loc_57b6c0
movsx ecx, byte ptr [esi + 015Dh]
mov eax, dword ptr [esi + 054h]
imul ecx, ecx, 0E2h
lea edx, [eax + eax*8]
mov cl, byte ptr [ecx + edx*2 + unk_8ce01b]
cmp cl, 1
jl short loc_57b6c0
cmp cl, 8
jg short loc_57b6c0
mov ecx, dword ptr [eax*4 + _ZN19CGenericGameStorage8ms_SlotsE]
test ecx, ecx
je short loc_57b6c0
push 03F800000h
push 0
push 4
jmp short loc_57b6c9
loc_57b6c0:
push 03F800000h
push 0
push 1
loc_57b6c9:
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine24ReportFrontendAudioEventEiff
loc_57b6d3:
mov ebx, dword ptr [esp + 020h]
test bl, bl
je short loc_57b70f
movsx ecx, byte ptr [esi + 015Dh]
mov eax, dword ptr [esi + 054h]
imul ecx, ecx, 0E2h
lea edx, [eax + eax*8]
cmp byte ptr [ecx + edx*2 + unk_8ce01b], 0Ch
jne short loc_57b70f
push 0
lea eax, [esp + 020h]
push eax
push ebx
mov ecx, esi
call near ptr _ZN12CMenuManager18ProcessMenuOptionsEaPhh
push ebx
mov ecx, esi
call near ptr _ZN12CMenuManager19CheckSliderMovementEa
loc_57b70f:
mov al, byte ptr [esp + 01Ch]
test al, al
pop edi
pop ebx
je short loc_57b74a
mov al, byte ptr [esi + 01AE9h]
test al, al
push 03F800000h
mov ecx, offset AudioEngine
push 0
je short loc_57b743
push 2
call near ptr _ZN12CAudioEngine24ReportFrontendAudioEventEiff
push -2
mov ecx, esi
call near ptr _ZN12CMenuManager17SwitchToNewScreenEa
pop esi
ret 014h
loc_57b743:
push 4
call near ptr _ZN12CAudioEngine24ReportFrontendAudioEventEiff
loc_57b74a:
pop esi
ret 014h
db 090h,090h
.text ends
end
