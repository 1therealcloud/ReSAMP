.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CMenuManager21SetDefaultPreferencesEa:near
extern _ZN15CAEAudioUtility22GetRandomNumberInRangeEii:near
extern _ZN7CCamera20m_bUseMouse3rdPersonE:byte
extern _ZN9CSprite2dC2Ev:near
extern _ZN9CSprite2dD2Ev:near
extern __vector_constructor:near
extern _eh_handler_574350:near
public _ZN12CMenuManagerC2Ev
.text segment byte public use32 'CODE'
_ZN12CMenuManagerC2Ev:
push -1
push offset _eh_handler_574350
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push ebx
push esi
push offset _ZN9CSprite2dD2Ev
push offset _ZN9CSprite2dC2Ev
mov esi, ecx
push 019h
push 4
lea eax, [esi + 0F8h]
push eax
mov dword ptr [esp + 01Ch], esi
call near ptr __vector_constructor
xor ebx, ebx
push 01Bh
mov ecx, esi
mov dword ptr [esp + 018h], ebx
mov byte ptr [esi + 0EAh], bl
mov byte ptr [esi + 01ADEh], bl
mov byte ptr [esi + 01B0Bh], bl
mov byte ptr [esi + 01B0Ah], bl
mov dword ptr [esi + 0DCh], ebx
call near ptr _ZN12CMenuManager21SetDefaultPreferencesEa
push 024h
mov ecx, esi
call near ptr _ZN12CMenuManager21SetDefaultPreferencesEa
mov dword ptr [esi + 0ECh], ebx
mov dword ptr [esi + 0F0h], ebx
mov byte ptr [esi + 01AE8h], bl
mov dword ptr [esi + 07Ch], 9
mov dword ptr [esi + 0ACh], ebx
mov byte ptr [esi + 0D0h], bl
mov byte ptr ds:[_ZN7CCamera20m_bUseMouse3rdPersonE], 1
mov ecx, dword ptr [esi + 0E0h]
mov edx, dword ptr [esi + 0E4h]
mov dword ptr [esi + 0BCh], ecx
push 3
mov ecx, esi
mov dword ptr [esi + 090h], ebx
mov byte ptr [esi + 0E9h], 1
mov dword ptr [esi + 0C0h], edx
mov dword ptr [esi + 01AF8h], ebx
mov dword ptr [esi + 01AFCh], ebx
mov byte ptr [esi + 0B8h], bl
mov dword ptr [esi + 01B00h], 010h
mov dword ptr [esi + 02Ch], ebx
mov byte ptr [esi + 034h], bl
call near ptr _ZN12CMenuManager21SetDefaultPreferencesEa
push 4
mov ecx, esi
call near ptr _ZN12CMenuManager21SetDefaultPreferencesEa
push 0Dh
push 1
call near ptr _ZN15CAEAudioUtility22GetRandomNumberInRangeEii
mov ecx, dword ptr [esp + 014h]
mov byte ptr [esi + 052h], al
add esp, 8
mov byte ptr [esi + 05Ah], bl
mov byte ptr [esi + 05Bh], bl
mov byte ptr [esi + 0EBh], bl
mov byte ptr [esi + 084h], bl
mov dword ptr [esi + 080h], ebx
mov byte ptr [esi + 085h], bl
mov dword ptr [esi + 088h], ebx
mov byte ptr [esi + 031h], bl
mov byte ptr [esi + 032h], bl
mov byte ptr [esi + 033h], bl
mov byte ptr [esi + 05Ch], bl
mov byte ptr [esi + 05Fh], bl
mov byte ptr [esi + 060h], bl
mov byte ptr [esi + 0F4h], bl
mov dword ptr [esi + 4], 043160000h
mov byte ptr [esi], 1
mov dword ptr [esi + 038h], 0FFFFFFFFh
mov byte ptr [esi + 020h], 1
mov dword ptr [esi + 064h], 043960000h
mov dword ptr [esi + 068h], 043A00000h
mov dword ptr [esi + 06Ch], 043600000h
mov eax, esi
pop esi
pop ebx
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h
.text ends
end
