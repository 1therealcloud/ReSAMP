.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo12GetModelInfoEPKcPi:near
extern _ZN14SurfaceInfos_c20GetSurfaceIdFromNameEPc:near
extern fOne:byte
extern g_surfaceInfos:byte
extern unk_858a14:byte
extern unk_8595ec:byte
public _ZN17ProcSurfaceInfo_c4InitEPcS0_ffiiffffffhh
public loc_5a2edf
public loc_5a2ef8
.text segment byte public use32 'CODE'
_ZN17ProcSurfaceInfo_c4InitEPcS0_ffiiffffffhh:
mov eax, dword ptr [esp + 4]
push esi
mov esi, ecx
push eax
mov ecx, offset g_surfaceInfos
call near ptr _ZN14SurfaceInfos_c20GetSurfaceIdFromNameEPc
mov edx, dword ptr [esp + 0Ch]
lea ecx, [esi + 4]
push ecx
push edx
mov byte ptr [esi], al
call near ptr _ZN10CModelInfo12GetModelInfoEPKcPi
add esp, 8
test eax, eax
jne short loc_5a2edf
xor al, al
pop esi
ret 038h
loc_5a2edf:
fld dword ptr [esp + 014h]
fcomp dword ptr ds:[unk_858a14]
fnstsw ax
test ah, 041h
jne short loc_5a2ef8
mov dword ptr [esp + 014h], 042A00000h
loc_5a2ef8:
fld dword ptr [esp + 010h]
mov edx, dword ptr [esp + 024h]
fmul dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 020h]
mov eax, dword ptr [esp + 010h]
mov dword ptr [esi + 020h], edx
fdivr dword ptr ds:[fOne]
mov edx, dword ptr [esp + 030h]
mov dword ptr [esi + 01Ch], ecx
mov ecx, dword ptr [esp + 02Ch]
mov dword ptr [esi + 02Ch], edx
movzx edx, byte ptr [esp + 03Ch]
mov dword ptr [esi + 8], eax
mov eax, dword ptr [esp + 028h]
mov dword ptr [esi + 028h], ecx
mov cl, byte ptr [esp + 038h]
mov dword ptr [esp + 038h], edx
mov dword ptr [esi + 024h], eax
mov eax, dword ptr [esp + 034h]
mov dword ptr [esi + 030h], eax
mov byte ptr [esi + 034h], cl
mov al, 1
fstp dword ptr [esi + 0Ch]
fld dword ptr [esp + 014h]
fmul dword ptr [esp + 014h]
fstp dword ptr [esi + 010h]
fild dword ptr [esp + 018h]
fmul dword ptr ds:[unk_8595ec]
fstp dword ptr [esi + 014h]
fild dword ptr [esp + 01Ch]
fmul dword ptr ds:[unk_8595ec]
fstp dword ptr [esi + 018h]
fild dword ptr [esp + 038h]
fstp dword ptr [esi + 038h]
pop esi
ret 038h
db 090h,090h,090h,090h
.text ends
end
