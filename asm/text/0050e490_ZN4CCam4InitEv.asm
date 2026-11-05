.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CIdleCam5ResetEb:near
extern gIdleCam:byte
extern gbCineyCamMessageDisplayed:byte
extern unk_8cc380:byte
extern unk_8cc384:byte
extern unk_8cc388:byte
extern unk_b6ec24:byte
extern unk_b6ec28:byte
extern unk_b6fd18:byte
public _ZN4CCam4InitEv
public loc_50e630
.text segment byte public use32 'CODE'
_ZN4CCam4InitEv:
sub esp, 0Ch
push ebx
push ebp
push esi
push edi
mov esi, ecx
mov ebx, 1
push ebx
mov ecx, offset gIdleCam
call near ptr _ZN8CIdleCam5ResetEb
mov dword ptr [esp + 010h], 0
mov ecx, dword ptr [esp + 010h]
lea eax, [esi + 0190h]
mov dword ptr [eax], ecx
mov dword ptr [esp + 014h], 0
mov edx, dword ptr [esp + 014h]
mov dword ptr [eax + 4], edx
mov dword ptr [esp + 018h], 0BF800000h
mov ecx, dword ptr [esp + 018h]
mov dword ptr [eax + 8], ecx
mov dword ptr [esp + 010h], 0
mov eax, dword ptr [esp + 010h]
lea edx, [esi + 01B4h]
mov dword ptr [edx], eax
mov dword ptr [esp + 014h], 0
mov ecx, dword ptr [esp + 014h]
mov dword ptr [esp + 018h], 03F800000h
mov eax, dword ptr [esp + 018h]
mov dword ptr [edx + 4], ecx
mov dword ptr [edx + 8], eax
xor eax, eax
mov edi, 4
mov word ptr [esi + 0Ch], di
mov byte ptr [esi + 0Bh], al
mov dword ptr [esi + 014h], ebx
mov dword ptr [esi + 018h], 9
mov dword ptr [esi + 01Ch], eax
mov byte ptr [esi + 3], bl
mov dword ptr [esi + 088h], eax
mov dword ptr [esi + 0C0h], eax
mov dword ptr [esi + 0B0h], eax
mov dword ptr [esi + 0D8h], 03F400000h
mov dword ptr [esi + 02Ch], 03D0EFA35h
mov dword ptr [esi + 0C4h], 041F00000h
mov dword ptr [esi + 0C8h], eax
mov dword ptr [esi + 022Ch], eax
mov dword ptr [esi + 0230h], eax
mov byte ptr [esi + 0Ah], bl
mov dword ptr [esi + 0BCh], eax
mov dword ptr [esi + 094h], eax
mov dword ptr [esi + 098h], eax
mov byte ptr [esi + 4], al
mov dword ptr [esi + 0CCh], eax
mov dword ptr [esi + 0D0h], eax
mov byte ptr [esi + 7], al
mov byte ptr [esi + 8], al
mov byte ptr [esi + 9], al
mov dword ptr [esi + 080h], 03EB2B8C3h
mov dword ptr [esi + 038h], 03F000000h
mov dword ptr [esi + 084h], 03FC00000h
mov dword ptr [esi + 028h], 3
mov byte ptr [esi + 6], al
mov dword ptr [esi + 030h], eax
mov dword ptr [esi + 034h], eax
mov dword ptr [esi + 05Ch], eax
mov dword ptr [esi + 060h], eax
mov dword ptr [esi + 064h], eax
mov dword ptr [esi + 068h], eax
mov dword ptr [esi + 07Ch], eax
mov dword ptr [esi + 08Ch], eax
mov dword ptr [esi + 048h], eax
mov dword ptr [esi + 04Ch], eax
mov dword ptr [esi + 050h], eax
mov dword ptr [esi + 06Ch], eax
mov dword ptr [esi + 0104h], eax
mov dword ptr [esi + 010Ch], eax
mov dword ptr [esi + 0108h], eax
mov dword ptr [esi + 0110h], eax
mov dword ptr [esi + 0114h], eax
mov dword ptr [esi + 0118h], 03F800000h
mov dword ptr [esi + 011Ch], eax
mov dword ptr [esi + 0120h], eax
mov dword ptr [esp + 010h], eax
mov dword ptr [esp + 014h], eax
mov dword ptr [esp + 018h], eax
lea ecx, [esi + 0208h]
lea edx, [esi + 01D8h]
nop
loc_50e630:
mov ebp, dword ptr [esp + 010h]
mov ebx, edx
mov dword ptr [ebx], ebp
mov ebp, dword ptr [esp + 014h]
mov dword ptr [ebx + 4], ebp
mov ebp, dword ptr [esp + 018h]
mov dword ptr [ecx], eax
add ecx, 4
add edx, 0Ch
dec edi
mov dword ptr [ebx + 8], ebp
jne short loc_50e630
mov dword ptr [esi + 0218h], eax
pop edi
pop esi
pop ebp
mov byte ptr ds:[unk_8cc380], 1
mov byte ptr ds:[gbCineyCamMessageDisplayed], 2
mov dword ptr ds:[unk_8cc384], 3
mov dword ptr ds:[unk_8cc388], 0FFFFFFFFh
mov dword ptr ds:[unk_b6ec24], eax
mov dword ptr ds:[unk_b6ec28], eax
mov byte ptr ds:[unk_b6fd18], al
pop ebx
add esp, 0Ch
ret
.text ends
end
