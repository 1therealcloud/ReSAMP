.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern PC_Scratch:byte
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN10CStreaming12RequestModelEii:near
extern _ZN10CStreaming19ms_disableStreamingE:byte
extern _ZN10CStreaming21ms_numModelsRequestedE:byte
extern _ZN6CWorld19ms_nCurrentScanCodeE:byte
extern _ZN7CEntity13GetIsOnScreenEv:near
extern _ZN7CEntity16IsEntityOccludedEv:near
extern _ZN8CGeneral16LimitRadianAngleEf:near
extern _ZN9CRenderer17m_loadingPriorityE:byte
extern _ZN9CRenderer20ms_vecCameraPositionE:byte
extern _ZN9CRenderer21AddEntityToRenderListEP7CEntityf:near
extern _ZN9CRenderer21SetupEntityVisibilityEP7CEntityRf:near
extern _ZN9CRenderer23ms_aInVisibleEntityPtrsE:byte
extern _ZN9CRenderer25ms_nNoOfInVisibleEntitiesE:byte
extern sub_553540:near
extern unk_858b40:byte
extern unk_858fe8:byte
extern unk_859aa4:byte
extern unk_863e10:byte
extern unk_8e4cd0:byte
extern unk_b7684c:byte
extern unk_b76851:byte
extern unk_b76874:byte
public _ZN9CRenderer14ScanSectorListEii
public loc_5548a8
public loc_5548d6
public loc_5548d8
public loc_5548f7
public loc_554910
public loc_55494f
public loc_55499f
public loc_5549a3
public loc_5549b9
public loc_5549cd
public loc_5549e0
public loc_554a1f
public loc_554a45
public loc_554a6f
public loc_554a99
public loc_554ad3
public loc_554ad5
public loc_554add
public loc_554b00
.text segment byte public use32 'CODE'
_ZN9CRenderer14ScanSectorListEii:
sub esp, 0Ch
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 01Ch]
lea eax, [esi - 03Ch]
mov dword ptr [esp + 01Ch], eax
fild dword ptr [esp + 01Ch]
push edi
mov edi, dword ptr [esp + 024h]
lea ecx, [edi - 03Ch]
fmul dword ptr ds:[unk_858b40]
mov dword ptr [esp + 020h], ecx
xor bl, bl
fadd dword ptr ds:[unk_858fe8]
fsub dword ptr ds:[_ZN9CRenderer20ms_vecCameraPositionE]
fild dword ptr [esp + 020h]
fmul dword ptr ds:[unk_858b40]
fadd dword ptr ds:[unk_858fe8]
fsub dword ptr ds:[unk_b76874]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fcomp dword ptr ds:[unk_859aa4]
fnstsw ax
test ah, 5
jp short loc_5548a8
fstp st(0)
fstp st(0)
jmp short loc_5548d6
loc_5548a8:
fxch st(1)
fchs
fxch st(1)
fpatan
fsub dword ptr ds:[unk_b7684c]
fstp dword ptr [esp + 020h]
mov edx, dword ptr [esp + 020h]
push edx
call near ptr _ZN8CGeneral16LimitRadianAngleEf
fabs
fcomp dword ptr ds:[unk_863e10]
add esp, 4
fnstsw ax
test ah, 5
jp short loc_5548d8
loc_5548d6:
mov bl, 1
loc_5548d8:
push edi
push esi
call near ptr sub_553540
add esp, 8
mov dword ptr [esp + 024h], offset PC_Scratch
mov dword ptr [esp + 014h], 5
mov ebp, 0FFFDFFFFh
loc_5548f7:
mov eax, dword ptr [esp + 024h]
mov eax, dword ptr [eax]
test eax, eax
db 0Fh,084h,0D8h,01h,00h,00h ; je 0x554add
mov edi, dword ptr [eax]
test edi, edi
db 0Fh,084h,0CEh,01h,00h,00h ; je 0x554add
nop
loc_554910:
mov esi, dword ptr [edi]
mov ax, word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE]
cmp word ptr [esi + 02Ch], ax
mov edi, dword ptr [edi + 4]
db 0Fh,084h,0B0h,01h,00h,00h ; je 0x554ad5
mov word ptr [esi + 02Ch], ax
mov eax, dword ptr [esi + 01Ch]
lea ecx, [esp + 018h]
push ecx
and eax, ebp
push esi
mov dword ptr [esi + 01Ch], eax
call near ptr _ZN9CRenderer21SetupEntityVisibilityEP7CEntityRf
add esp, 8
cmp eax, 3
db 0Fh,087h,08Dh,01h,00h,00h ; ja 0x554ad5
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x554b00]
dd offset loc_554b00
loc_55494f:
mov al, byte ptr ds:[_ZN10CStreaming19ms_disableStreamingE]
test al, al
jne near ptr loc_554ad5
mov ecx, esi
call near ptr _ZN7CEntity13GetIsOnScreenEv
test al, al
je near ptr loc_554ad5
mov al, byte ptr ds:[unk_b76851]
test al, al
jne near ptr loc_554ad5
movsx eax, word ptr [esi + 022h]
lea edx, [eax + eax*4]
cmp byte ptr [edx*4 + unk_8e4cd0], 1
je short loc_55499f
mov ecx, esi
call near ptr _ZN7CEntity16IsEntityOccludedEv
test al, al
jne short loc_5549a3
test bl, bl
je short loc_5549a3
mov byte ptr ds:[_ZN9CRenderer17m_loadingPriorityE], 1
loc_55499f:
test bl, bl
jne short loc_5549b9
loc_5549a3:
mov al, byte ptr ds:[_ZN9CRenderer17m_loadingPriorityE]
test al, al
je short loc_5549b9
cmp dword ptr ds:[_ZN10CStreaming21ms_numModelsRequestedE], 1
jge near ptr loc_554ad5
loc_5549b9:
movsx eax, word ptr [esi + 022h]
push 0
push eax
call near ptr _ZN10CStreaming12RequestModelEii
add esp, 8
jmp near ptr loc_554ad5
loc_5549cd:
mov ecx, dword ptr [esp + 018h]
push ecx
push esi
call near ptr _ZN9CRenderer21AddEntityToRenderListEP7CEntityf
add esp, 8
jmp near ptr loc_554ad5
loc_5549e0:
mov dl, byte ptr [esi + 036h]
and dl, 7
cmp dl, 4
jne near ptr loc_554ad5
movsx eax, word ptr [esi + 022h]
mov ecx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov edx, dword ptr [ecx]
call dword ptr [edx + 4]
test eax, eax
je near ptr loc_554ad5
mov ax, word ptr [eax + 012h]
and ax, 07800h
cmp ax, 02000h
je short loc_554a1f
cmp ax, 02800h
jne near ptr loc_554ad5
loc_554a1f:
mov ecx, dword ptr [esi + 01Ch]
or ecx, 020000h
mov eax, ecx
test eax, 0200000h
mov dword ptr [esi + 01Ch], ecx
je near ptr loc_554ad5
mov ecx, dword ptr [esi + 014h]
test ecx, ecx
lea eax, [ecx + 030h]
jne short loc_554a45
lea eax, [esi + 4]
loc_554a45:
fld dword ptr ds:[_ZN9CRenderer20ms_vecCameraPositionE]
mov dword ptr [esp + 020h], 041F00000h
fsub dword ptr [eax]
mov al, byte ptr [esi + 036h]
and al, 7
cmp al, 2
jne short loc_554a6f
test byte ptr [esi + 042Dh], 1
je short loc_554a6f
mov dword ptr [esp + 020h], 043480000h
loc_554a6f:
fld dword ptr [esp + 020h]
fchs
fstp dword ptr [esp + 010h]
fcom dword ptr [esp + 010h]
fnstsw ax
test ah, 041h
jne short loc_554ad3
fcomp dword ptr [esp + 020h]
fnstsw ax
test ah, 5
jp short loc_554ad5
test ecx, ecx
lea eax, [ecx + 030h]
jne short loc_554a99
lea eax, [esi + 4]
loc_554a99:
fld dword ptr ds:[unk_b76874]
fsub dword ptr [eax + 4]
fcom dword ptr [esp + 010h]
fnstsw ax
test ah, 041h
jne short loc_554ad3
fcomp dword ptr [esp + 020h]
fnstsw ax
test ah, 5
jp short loc_554ad5
mov eax, dword ptr ds:[_ZN9CRenderer25ms_nNoOfInVisibleEntitiesE]
cmp eax, 095h
jge short loc_554ad5
mov dword ptr [eax*4 + _ZN9CRenderer23ms_aInVisibleEntityPtrsE], esi
inc eax
mov dword ptr ds:[_ZN9CRenderer25ms_nNoOfInVisibleEntitiesE], eax
jmp short loc_554ad5
loc_554ad3:
fstp st(0)
loc_554ad5:
test edi, edi
db 0Fh,085h,033h,0FEh,0FFh,0FFh ; jne 0x554910
loc_554add:
mov ecx, dword ptr [esp + 024h]
mov eax, dword ptr [esp + 014h]
add ecx, 4
dec eax
mov dword ptr [esp + 024h], ecx
mov dword ptr [esp + 014h], eax
db 0Fh,085h,00h,0FEh,0FFh,0FFh ; jne 0x5548f7
pop edi
pop esi
pop ebp
pop ebx
add esp, 0Ch
ret
nop
loc_554b00:
dd offset loc_5549e0
dd offset loc_5549cd
dd offset loc_554a1f
dd offset loc_55494f
.text ends
end
