.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern TheCamera:byte
extern _Z17FindPlayerVehicleib:near
extern _ZN4CCam4InitEv:near
extern _ZN6CWorld13PlayerInFocusE:byte
extern _ZN6CWorld7PlayersE:byte
extern _ZN7CCamera13SetMotionBlurEiiiii:near
extern _ZN7CCamera21ClearPlayerWeaponModeEv:near
extern _ZN7CCamera21m_fMouseAccelVerticalE:byte
extern _ZN7CCamera30InitialiseScriptableComponentsEv:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZN7CMatrix8SetScaleEf:near
extern unk_86a468:byte
extern unk_86a46c:byte
extern unk_8cc380:byte
extern unk_b6ec10:byte
extern unk_b6ec14:byte
extern unk_ba67a5:byte
extern unk_c3efab:byte
public _ZN7CCamera4InitEv
public loc_5bc74c
public loc_5bc759
public loc_5bc765
public loc_5bc7be
public loc_5bc7cd
.text segment byte public use32 'CODE'
_ZN7CCamera4InitEv:
sub esp, 0Ch
push ebx
push ebp
push esi
mov esi, ecx
push edi
lea ebp, [esi + 018h]
xor eax, eax
mov ecx, 0358h
mov edi, ebp
rep stosd
xor ebx, ebx
mov ecx, offset TheCamera
mov dword ptr [esi + 0954h], ebx
call near ptr _ZN7CCamera30InitialiseScriptableComponentsEv
lea ecx, [esi + 0174h]
mov byte ptr [esi + 027h], bl
mov byte ptr [esi + 03Eh], bl
mov dword ptr [esi + 0140h], ebx
mov byte ptr [esi + 01Ch], bl
call near ptr _ZN4CCam4InitEv
lea ecx, [esi + 03ACh]
call near ptr _ZN4CCam4InitEv
lea ecx, [esi + 05E4h]
call near ptr _ZN4CCam4InitEv
fld dword ptr ds:[unk_86a46c]
fsub dword ptr ds:[unk_86a468]
mov eax, 4
mov word ptr [esi + 0180h], ax
mov word ptr [esi + 03B8h], ax
mov eax, dword ptr ds:[unk_86a468]
fstp dword ptr [esi + 0274h]
mov ecx, esi
mov byte ptr [esi + 041h], bl
mov byte ptr [esi + 042h], bl
mov byte ptr [esi + 043h], bl
mov byte ptr [esi + 044h], 1
mov byte ptr [esi + 040h], bl
mov dword ptr [esi + 0270h], eax
mov dword ptr [esi + 0250h], 0BF0CCCCDh
mov dword ptr [esi + 0254h], 03FC00000h
mov dword ptr [esi + 0258h], 040666666h
mov dword ptr [esi + 025Ch], 03D75C28Fh
mov dword ptr [esi + 0260h], 0BDCCCCCDh
mov dword ptr [esi + 0264h], ebx
mov dword ptr [esi + 0268h], 0BD8F5C29h
mov dword ptr [esi + 026Ch], 03F668113h
mov byte ptr [esi + 02Dh], bl
call near ptr _ZN7CCamera21ClearPlayerWeaponModeEv
mov byte ptr [esi + 022h], bl
mov dword ptr [esi + 0390h], ebx
mov dword ptr [esi + 05C8h], ebx
mov dword ptr [esi + 0800h], ebx
mov dword ptr [esi + 01C8h], ebx
mov dword ptr [esi + 01CCh], ebx
mov dword ptr [esi + 0400h], ebx
mov dword ptr [esi + 0404h], ebx
mov byte ptr [esi + 0176h], bl
mov byte ptr [esi + 03AEh], bl
mov byte ptr [esi + 05E6h], bl
mov dword ptr [esi + 039Ch], ebx
mov dword ptr [esi + 05D4h], ebx
mov dword ptr [esi + 080Ch], ebx
mov byte ptr [esi + 03Fh], bl
mov dword ptr [esi + 0C10h], 03E800000h
mov dword ptr [esi + 0C14h], 03F400000h
mov dword ptr [esi + 0C20h], 03F59999Ah
mov byte ptr [esi + 050h], bl
mov dword ptr [esi + 05Ch], ebx
mov dword ptr [esi + 012Ch], ebx
mov dword ptr [esi + 0C34h], 01Eh
mov byte ptr [esi + 025h], bl
mov byte ptr [esi + 03Ah], bl
mov dword ptr [esi + 081Ch], ebx
mov dword ptr [esi + 0820h], ebx
mov byte ptr [esi + 026h], bl
mov byte ptr [esi + 028h], bl
mov dword ptr [esi + 0138h], 03F666666h
mov byte ptr [esi + 031h], bl
mov byte ptr [esi + 04Fh], bl
mov byte ptr [ebp], bl
mov eax, 2
push ebx
lea edi, [esi + 0958h]
push -1
mov byte ptr [esi + 019h], bl
mov word ptr [esi + 046h], 032h
mov word ptr [esi + 048h], 031h
mov word ptr [esi + 04Ah], 3
mov word ptr [esi + 04Ch], 030h
mov byte ptr [esi + 03Dh], bl
mov dword ptr [esi + 0134h], ebx
mov byte ptr [esi + 030h], bl
mov dword ptr [esi + 0B4h], eax
mov dword ptr [esi + 0C8h], eax
mov dword ptr [esi + 0C0h], ebx
mov dword ptr [esi + 0BCh], ebx
mov dword ptr [esi + 0B8h], ebx
mov dword ptr [esi + 0D4h], ebx
mov dword ptr [esi + 0D0h], ebx
mov dword ptr [esi + 0CCh], ebx
mov dword ptr [edi], ebx
call near ptr _Z17FindPlayerVehicleib
add esp, 8
test eax, eax
jne short loc_5bc74c
movzx ecx, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
imul ecx, ecx, 0190h
mov edx, dword ptr [ecx + _ZN6CWorld7PlayersE]
mov dword ptr [edi], edx
jmp short loc_5bc759
loc_5bc74c:
push ebx
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
mov dword ptr [edi], eax
loc_5bc759:
mov ecx, dword ptr [edi]
cmp ecx, ebx
je short loc_5bc765
push edi
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_5bc765:
mov ebp, 03F800000h
mov byte ptr [esi + 023h], bl
mov dword ptr [esi + 0144h], ebx
mov dword ptr [esi + 0148h], ebx
mov byte ptr [esi + 03Dh], bl
mov byte ptr [esi + 03Ch], bl
mov byte ptr [esi + 056h], bl
mov dword ptr [esi + 0154h], ebp
mov dword ptr [esi + 0120h], ebx
cmp byte ptr ds:[unk_ba67a5], bl
jne short loc_5bc7be
mov byte ptr [esi + 051h], bl
mov byte ptr ds:[unk_c3efab], bl
mov dword ptr [esi + 0BFCh], ebx
mov byte ptr [esi + 052h], bl
mov dword ptr [esi + 0C08h], ebx
mov dword ptr [esi + 0C00h], ebx
mov dword ptr ds:[_ZN7CCamera21m_fMouseAccelVerticalE], 03AC49BA6h
loc_5bc7be:
cmp byte ptr ds:[unk_ba67a5], 1
jne short loc_5bc7cd
mov dword ptr [esi + 0C08h], ebx
loc_5bc7cd:
mov edi, 4
push ebp
lea ecx, [esi + 0974h]
mov byte ptr [esi + 033h], bl
mov word ptr [esi + 0C3Ch], 1
mov byte ptr [esi + 038h], bl
mov byte ptr [esi + 039h], bl
mov dword ptr [esi + 0D8h], ebx
mov dword ptr [esi + 0C4h], ebx
mov byte ptr [esi + 036h], bl
mov dword ptr [esi + 0130h], 0428C0000h
mov word ptr [esi + 0C38h], di
mov byte ptr [esi + 02Ah], bl
mov byte ptr [esi + 037h], bl
call near ptr _ZN7CMatrix8SetScaleEf
mov byte ptr [esi + 034h], bl
mov byte ptr [esi + 024h], bl
mov dword ptr [esi + 064h], 01388h
mov dword ptr [esi + 06Ch], ebx
mov byte ptr [esi + 021h], bl
push ebx
mov dword ptr [esi + 070h], ebx
mov dword ptr [esi + 074h], ebx
push ebx
mov dword ptr [esi + 0F0h], ebp
push 0FFh
mov byte ptr [esi + 01Ah], bl
mov byte ptr [esi + 01Bh], bl
push 0FFh
mov dword ptr [esi + 0A0h], ebx
push 0FFh
mov ecx, esi
mov byte ptr [esi + 04Eh], bl
call near ptr _ZN7CCamera13SetMotionBlurEiiiii
mov byte ptr [esi + 01Eh], bl
mov byte ptr [esi + 054h], bl
mov dword ptr [esi + 0A8h], 6
mov dword ptr [esi + 0ACh], ebx
mov dword ptr [esi + 0124h], ebx
mov dword ptr [esi + 0128h], ebx
lea eax, [esi + 083Ch]
mov dword ptr [esp + 010h], 0
mov ecx, dword ptr [esp + 010h]
mov dword ptr [eax], ecx
mov dword ptr [esp + 014h], 0
mov edx, dword ptr [esp + 014h]
mov dword ptr [eax + 4], edx
mov dword ptr [esp + 018h], 0
mov ecx, dword ptr [esp + 018h]
mov dword ptr [eax + 8], ecx
mov dword ptr [esi + 094h], edi
mov dword ptr [esi + 098h], ebx
mov byte ptr [esi + 029h], 1
mov byte ptr [esi + 058h], bl
mov dword ptr [esi + 078h], ebx
mov byte ptr [esi + 02Bh], 1
mov byte ptr [esi + 02Ch], bl
mov dword ptr ds:[unk_b6ec14], 03F07AE14h
mov dword ptr ds:[unk_b6ec10], 03ECCCCCDh
mov dword ptr [esi + 0164h], ebx
mov word ptr [esi + 0168h], bx
pop edi
mov byte ptr ds:[unk_8cc380], 1
mov byte ptr [esi + 0971h], 1
pop esi
pop ebp
pop ebx
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
