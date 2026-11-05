.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AudioEngine:byte
extern CPad__WheelDownJustDown:near
extern CPad__WheelUpJustDown:near
extern ControlsManager:byte
extern _ZN12CAudioEngine24ReportFrontendAudioEventEiff:near
extern _ZN12CMenuManager21CheckCodesForControlsEi:near
extern _ZN24CControllerConfigManager20GetJoyButtonJustDownEv:near
extern _ZN4CPad20EditCodesForControlsEPii:near
extern _ZN4CPad23NewMouseControllerStateE:byte
extern _ZN4CPad23OldMouseControllerStateE:byte
extern _ZN4CPad6GetPadEi:near
extern sub_57c440:near
extern sub_57c460:near
extern unk_b73419:byte
extern unk_b7341a:byte
extern unk_b7342d:byte
extern unk_b7342e:byte
public _ZN12CMenuManager25CheckRedefineControlInputEv
public loc_57e4f8
public loc_57e547
public loc_57e56c
public loc_57e592
public loc_57e5b2
public loc_57e5d2
public loc_57e5f2
public loc_57e610
public loc_57e628
public loc_57e637
public loc_57e649
public loc_57e680
public loc_57e690
public loc_57e698
public loc_57e6a1
public loc_57e6ba
public loc_57e6bb
public loc_57e6d1
.text segment byte public use32 'CODE'
_ZN12CMenuManager25CheckRedefineControlInputEv:
push ecx
push ebx
push esi
mov esi, ecx
mov al, byte ptr [esi + 01B09h]
xor ebx, ebx
db 03Ah,0C3h ; cmp al, bl
je near ptr loc_57e6bb
cmp byte ptr [esi + 01B08h], bl
je short loc_57e4f8
mov byte ptr [esi + 01B08h], bl
jmp near ptr loc_57e6bb
loc_57e4f8:
mov eax, dword ptr [esi + 0F0h]
push edi
push 1
push eax
call near ptr _ZN4CPad20EditCodesForControlsEPii
push ebx
mov dword ptr [esi + 0F0h], eax
mov dword ptr [esi + 01AE0h], ebx
mov dword ptr [esi + 01AE4h], ebx
call near ptr _ZN4CPad6GetPadEi
mov al, byte ptr ds:[_ZN4CPad23NewMouseControllerStateE]
add esp, 0Ch
db 03Ah,0C3h ; cmp al, bl
mov edi, 3
je short loc_57e547
cmp byte ptr ds:[_ZN4CPad23OldMouseControllerStateE], bl
jne short loc_57e547
mov dword ptr [esi + 01AE0h], 1
jmp near ptr loc_57e610
loc_57e547:
push ebx
call near ptr _ZN4CPad6GetPadEi
mov al, byte ptr ds:[unk_b73419]
add esp, 4
db 03Ah,0C3h ; cmp al, bl
je short loc_57e56c
cmp byte ptr ds:[unk_b7342d], bl
jne short loc_57e56c
mov dword ptr [esi + 01AE0h], edi
jmp near ptr loc_57e610
loc_57e56c:
push ebx
call near ptr _ZN4CPad6GetPadEi
mov al, byte ptr ds:[unk_b7341a]
add esp, 4
db 03Ah,0C3h ; cmp al, bl
je short loc_57e592
cmp byte ptr ds:[unk_b7342e], bl
jne short loc_57e592
mov dword ptr [esi + 01AE0h], 2
jmp short loc_57e610
loc_57e592:
push ebx
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr CPad__WheelUpJustDown
test al, al
je short loc_57e5b2
mov dword ptr [esi + 01AE0h], 4
jmp short loc_57e610
loc_57e5b2:
push ebx
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr CPad__WheelDownJustDown
test al, al
je short loc_57e5d2
mov dword ptr [esi + 01AE0h], 5
jmp short loc_57e610
loc_57e5d2:
push ebx
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr sub_57c440
test al, al
je short loc_57e5f2
mov dword ptr [esi + 01AE0h], 6
jmp short loc_57e610
loc_57e5f2:
push ebx
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr sub_57c460
test al, al
je short loc_57e610
mov dword ptr [esi + 01AE0h], 7
loc_57e610:
mov ecx, offset ControlsManager
call near ptr _ZN24CControllerConfigManager20GetJoyButtonJustDownEv
cmp eax, ebx
mov dword ptr [esi + 01AE4h], eax
jne short loc_57e628
mov edi, dword ptr [esp + 0Ch]
loc_57e628:
mov edx, dword ptr [esi + 01AE0h]
cmp edx, ebx
je short loc_57e637
mov edi, 2
loc_57e637:
mov ecx, dword ptr [esi + 0F0h]
mov ecx, dword ptr [ecx]
cmp ecx, 0420h
je short loc_57e649
xor edi, edi
loc_57e649:
cmp byte ptr [esi + 01B14h], bl
je short loc_57e6a1
cmp byte ptr [esi + 01B0Ah], bl
je short loc_57e680
push 03F800000h
push ebx
push 1
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine24ReportFrontendAudioEventEiff
mov byte ptr [esi + 01B14h], bl
mov byte ptr [esi + 01B0Bh], 1
mov byte ptr [esi + 01B0Ah], bl
jmp short loc_57e6ba
loc_57e680:
cmp ecx, 0420h
jne short loc_57e690
cmp edx, ebx
jne short loc_57e690
cmp eax, ebx
je short loc_57e698
loc_57e690:
push edi
mov ecx, esi
call near ptr _ZN12CMenuManager21CheckCodesForControlsEi
loc_57e698:
mov byte ptr [esi + 01B15h], 1
jmp short loc_57e6ba
loc_57e6a1:
mov dword ptr [esi + 0F0h], ebx
mov byte ptr [esi + 01B09h], bl
mov dword ptr [esi + 038h], 0FFFFFFFFh
mov byte ptr [esi + 01B08h], bl
loc_57e6ba:
pop edi
loc_57e6bb:
cmp dword ptr [esi + 0ECh], ebx
jne short loc_57e6d1
cmp dword ptr [esi + 0F0h], ebx
jne short loc_57e6d1
pop esi
xor al, al
pop ebx
pop ecx
ret
loc_57e6d1:
pop esi
mov al, 1
pop ebx
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
